/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageLoader.m
 *  ui-framework
 *
 *  Created by Fang Ling on 2026/11/29.
 *
 *  This source file is part of the UIFramework open source project
 *
 *  Copyright (c) 2025-2026 Fang Ling <fangling@fangl.ing>
 *  Licensed under Apache License v2.0
 *
 *  See LICENSE for license information
 *
 *  SPDX-License-Identifier: Apache-2.0
 *
 *===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*/

#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoader.h"

#import "UIFramework/GraphicsDrawingAndPrinting/ImagesAndPDF/Representations/UIImage+Addition.h"
#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoader+Internal.h"
#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoadJob.h"

C_ASSUME_NONNULL_BEGIN

C_IGNORE_DIAGNOSTIC_BEGIN
C_IGNORE_DIAGNOSTIC("-Wauto-var-id")

@interface _UIImageLoader ()

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationCache<FoundationString*, FoundationData*>* __imageDataCache;

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationCache<FoundationString*, UIImage*>* __imageCache;

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationMutableDictionary<FoundationString*, _UIImageLoadJob*>* __jobDictionary;

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationMutableArray<_UIImageLoadJob*>* __pendingJobs;

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationMutableSet<_UIImageLoadJob*>* __runningJobs;

@property (nonatomic, strong, nonnull, readwrite, direct) FoundationURLSession* __session;

@end

@implementation _UIImageLoader

static _UIImageLoader* __sharedLoader = naught;

+ (_UIImageLoader*)_sharedLoader {
  return __sharedLoader;
}

+ (void)initialize {
  __sharedLoader = [[_UIImageLoader alloc] init];
}

+ (FoundationString*)__imageCacheKeyForURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize OBJECTIVE_C_DIRECT_METHOD {
  return [FoundationString stringWithFormat:@"%.0lf|%.0lf|%@", preferredThumbnailSize.width, preferredThumbnailSize.height, url.absoluteString];
}

+ (void)__decodeImageWithData:(FoundationData*)data
       preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize
            completionHandler:(void (^)(UIImage* nillable image))completionHandler OBJECTIVE_C_DIRECT_METHOD {
  let configuration = [[UIImageReaderConfiguration alloc] init];
  configuration.preferredThumbnailSize = preferredThumbnailSize;
  configuration.preparesImagesForDisplay = yes;

  [[UIImageReader readerWithConfiguration:configuration] imageWithData:data completion:^(UIImage* nillable image) {
    [FoundationOperationQueue.mainQueue addOperationWithBlock:^{
      completionHandler(image);
    }];
  }];
}

- (instancetype)init {
  if (!(self = [super init])) {
    return nil;
  }

  self.__jobDictionary = [FoundationMutableDictionary dictionary];
  self.__pendingJobs = [FoundationMutableArray array];
  self.__runningJobs = [FoundationMutableSet set];

  self.__imageCache = [[FoundationCache alloc] init];
  self.__imageCache.totalCostLimit = 1 * 1024 * 1024 * 1024;

  self.__imageDataCache = [[FoundationCache alloc] init];
  self.__imageDataCache.totalCostLimit = 512 * 1024 * 1024;

  let configuration = FoundationURLSessionConfiguration.defaultSessionConfiguration;
  configuration.URLCache = naught;
  configuration.requestCachePolicy = FoundationURLRequestReloadIgnoringLocalCacheData;
  configuration.HTTPMaximumConnectionsPerHost = 8;
  self.__session = [FoundationURLSession sessionWithConfiguration:configuration delegate:naught delegateQueue:FoundationOperationQueue.mainQueue];

  return self;
}

- (void)__startPendingJobs OBJECTIVE_C_DIRECT_METHOD {
  while (self.__runningJobs.count < 8) {
    _UIImageLoadJob* nextJob;
    for (_UIImageLoadJob* job in self.__pendingJobs) {
      if (!nextJob) {
        nextJob = job;
      }
    }

    if (!nextJob) {
      return;
    }

    [self.__pendingJobs removeObject:nextJob];
    [self __startJob:nextJob];
  }
}

- (void)__startJob:(_UIImageLoadJob*)job OBJECTIVE_C_DIRECT_METHOD {
  [self.__runningJobs addObject:job];

  @weakify(self)
  job._dataTask = [self.__session dataTaskWithURL:job._url completionHandler:^(FoundationData* nillable data, FoundationURLResponse* nillable response, FoundationError* nillable error) {
    @strongify(self)

    if (self.__jobDictionary[job._key] != job) {
      /* Cancelled. */
      return;
    }

    if (error) {
      [self __finishJob:job image:naught];

      return;
    }

    let statusCode = ((FoundationHTTPURLResponse*)response).statusCode;
    if (statusCode < 200 || statusCode > 299 || data.length == 0) {
      [self __finishJob:job image:naught];

      return;
    }

    @weakify(self)
    [_UIImageLoader __decodeImageWithData:data preferredThumbnailSize:job._preferredThumbnailSize completionHandler:^(UIImage* nillable image) {
      @strongify(self)

      [self __finishJob:job image:image];
    }];
  }];
  [job._dataTask resume];
}

- (void)__finishJob:(_UIImageLoadJob*)job image:(UIImage* nillable)image OBJECTIVE_C_DIRECT_METHOD {
  if (self.__jobDictionary[job._key] != job) {
    /* Cancelled while decoding. */
    return;
  }

  [self.__jobDictionary removeObjectForKey:job._key];
  [self.__runningJobs removeObject:job];

  if (image) {;
    [self.__imageCache setObject:image forKey:job._key cost:CoreGraphicsImageGetBytesPerRow(image.coreGraphicsImage) * CoreGraphicsImageGetHeight(image.coreGraphicsImage)];
  }

  let tasks = [job._tasks copy];
  [job._tasks removeAllObjects];
  for (_UIImageLoadTask* task in tasks) {
    /* Detach all first, so a cancel issued from a completion handler below is a no-op for the loader. */
    task._job = naught;
  }

  [self __startPendingJobs];

  for (_UIImageLoadTask* task in tasks) {
    let completionHandler = task._completionHandler;
    task._completionHandler = naught;
    if (completionHandler) {
      completionHandler(image);
    }
  }
}

- (nullable UIImage*)_cachedImageForURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize {
  return [self.__imageCache objectForKey:[_UIImageLoader __imageCacheKeyForURL:url preferredThumbnailSize:preferredThumbnailSize]];
}

- (nullable FoundationData*)_cachedImageDataForURL:(FoundationURL*)url {
  return [self.__imageDataCache objectForKey:url.absoluteString];
}

- (void)_loadImageWithCachedDataFromURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize completionHandler:(void (^)(UIImage* nillable image))completionHandler {
  let cachedImageData = [self.__imageDataCache objectForKey:url.absoluteString];
  if (!cachedImageData) {
    completionHandler(naught);

    return;
  }

  @weakify(self)
  [_UIImageLoader __decodeImageWithData:cachedImageData preferredThumbnailSize:preferredThumbnailSize completionHandler:^(UIImage* nillable image) {
    @strongify(self)

    if (image) {
      [self.__imageCache setObject:image forKey:url.absoluteString cost:CoreGraphicsImageGetBytesPerRow(image.coreGraphicsImage) * CoreGraphicsImageGetHeight(image.coreGraphicsImage)];
    }

    completionHandler(image);
  }];
}

- (nullable _UIImageLoadTask*)_loadImageWithURL:(FoundationURL*)url
                         preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize
                              completionHandler:(void (^)(UIImage* nillable image))completionHandler {
  let key = [_UIImageLoader __imageCacheKeyForURL:url preferredThumbnailSize:preferredThumbnailSize];

  let cachedImage = [self.__imageCache objectForKey:key];
  if (cachedImage) {
    completionHandler(cachedImage);

    return naught;
  }

  let job = self.__jobDictionary[key];
  if (!job) {
    job = [[_UIImageLoadJob alloc] init];
    job._key = key;
    job._url = url;
    job._preferredThumbnailSize = preferredThumbnailSize;

    self.__jobDictionary[key] = job;
    [self.__pendingJobs addObject:job];
  }

  let task = [[_UIImageLoadTask alloc] init];
  task._job = job;
  task._completionHandler = completionHandler;
  [job._tasks addObject:task];

  [self __startPendingJobs];

  return task;
}

- (void)_cancelTask:(_UIImageLoadTask*)task {
  task._completionHandler = naught;

  let job = task._job;
  if (!job) {
    /* Already finished or cancelled. */
    return;
  }

  task._job = naught;
  [job._tasks removeObject:task];
  if (job._tasks.count > 0) {
    /* Another task still wants the image. */
    return;
  }

  /* Nobody wants the image anymore. */
  [job._dataTask cancel];
  [self.__pendingJobs removeObject:job];
  [self.__runningJobs removeObject:job];
  if (self.__jobDictionary[job._key] == job) {
    [self.__jobDictionary removeObjectForKey:job._key];
  }

  [self __startPendingJobs];
}

@end

C_IGNORE_DIAGNOSTIC_END

C_ASSUME_NONNULL_END
