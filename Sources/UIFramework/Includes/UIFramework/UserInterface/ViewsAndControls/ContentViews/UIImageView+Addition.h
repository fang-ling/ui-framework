/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  UIImageView+Addition.h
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

#ifndef UI_IMAGE_VIEW_ADDITION_H
#define UI_IMAGE_VIEW_ADDITION_H

#import <CFramework/CFramework.h>
#import <CoreGraphicsFramework/CoreGraphicsFramework.h>
#import <FoundationFramework/FoundationFramework.h>

#if C_TARGET_OS_APPLE

#import <UIKit/UIKit.h>

#endif

C_ASSUME_NONNULL_BEGIN

@interface UIImageView (Addition)

/**
 * Asynchronously loads and displays the image at the specified URL.
 *
 * - Parameters:
 *   - url: The URL of the image to display.
 *   - preferredThumbnailSize: The thumbnail size in pixels that the image loader makes the image.
 */
- (void)setImageWithURL:(FoundationURL*)url preferredThumbnailSize:(CoreGraphicsSize)preferredThumbnailSize;

/**
 * Cancels the image load currently running for the image view, if any.
 */
- (void)cancelCurrentImageLoad;

@end

C_ASSUME_NONNULL_END

#endif
