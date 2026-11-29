/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageLoader.h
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

#ifndef _UI_IMAGE_LOADER_H
#define _UI_IMAGE_LOADER_H

#import <UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoadTask.h>

#import <CFramework/CFramework.h>
#import <CoreGraphicsFramework/CoreGraphicsFramework.h>
#import <FoundationFramework/FoundationFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

#if C_TARGET_OS_APPLE

#import <UIKit/UIKit.h>

#endif

C_ASSUME_NONNULL_BEGIN

@interface _UIImageLoader: ObjectiveCObject

@property (class, nonatomic, strong, nonnull, readonly) _UIImageLoader* _sharedLoader;

- (nullable UIImage*)_cachedImageForURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize;

- (nullable FoundationData*)_cachedImageDataForURL:(FoundationURL*)url;

- (void)_loadImageWithCachedDataFromURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize completionHandler:(void (^)(UIImage* nillable image))completionHandler;

- (nullable _UIImageLoadTask*)_loadImageWithURL:(FoundationURL*)url
                         preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize
                              completionHandler:(void (^)(UIImage* nillable image))completionHandler;

@end

C_ASSUME_NONNULL_END

#endif
