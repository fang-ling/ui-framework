/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  UIImageView+Addition.m
 *  ui-framework
 *
 *  Created by Fang Ling on 2026/11/28.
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

#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/UIImageView+Addition.h"

#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoader.h"
#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageViewLoadTaskAssociatedObject.h"

#import <ObjectiveCFramework/ObjectiveCFramework.h>

C_ASSUME_NONNULL_BEGIN

C_IGNORE_DIAGNOSTIC_BEGIN
C_IGNORE_DIAGNOSTIC("-Wauto-var-id")

static const CInteger8 __UIImageViewImageLoadTaskAssociatedObjectKey;

@implementation UIImageView (Addition)

- (void)__setImageLoadTask:(_UIImageLoadTask* nillable)imageLoadTask OBJECTIVE_C_DIRECT_METHOD {
  let associatedObject = imageLoadTask ? [[_UIImageViewLoadTaskAssociatedObject alloc] _initWithTask:imageLoadTask] : naught;
  ObjectiveCObjectSetAssociatedObject(self, &__UIImageViewImageLoadTaskAssociatedObjectKey, associatedObject, ObjectiveCAssociationPolicyRetainNonatomic);
}

- (void)setImageWithURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize {
  [self cancelCurrentImageLoad];

  let cachedImage = [_UIImageLoader._sharedLoader _cachedImageForURL:url preferredThumbnailSize:preferredThumbnailSize];
  if (cachedImage) {
    self.image = cachedImage;

    return;
  }

  let cachedImageData = [_UIImageLoader._sharedLoader _cachedImageDataForURL:url];
  if (cachedImageData) {
    @weakify(self)
    [_UIImageLoader._sharedLoader _loadImageWithCachedDataFromURL:url preferredThumbnailSize:preferredThumbnailSize completionHandler:^(UIImage* nillable image) {
      @strongify(self)

      if (image) {
        self.image = image;
      }
    }];

    return;
  }

  @weakify(self)
  [self __setImageLoadTask:[_UIImageLoader._sharedLoader _loadImageWithURL:url preferredThumbnailSize:preferredThumbnailSize completionHandler:^(UIImage* nillable image) {
    @strongify(self)

    /* Clear current task. */
    [self __setImageLoadTask:naught];

    if (image) {
      [UIView transitionWithView:self
                        duration:0.15
                         options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction
                      animations:^{ self.image = image; }
                      completion:naught];
    }
  }]];
}

- (void)cancelCurrentImageLoad {
  /* Releasing the associated object cancels its request. */
  [self __setImageLoadTask:naught];
}

@end

C_IGNORE_DIAGNOSTIC_END

C_ASSUME_NONNULL_END
