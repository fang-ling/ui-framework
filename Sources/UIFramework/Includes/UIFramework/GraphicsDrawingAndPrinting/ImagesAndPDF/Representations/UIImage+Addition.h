/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  UIImage+Addition.h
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

#ifndef UI_IMAGE_ADDITION_H
#define UI_IMAGE_ADDITION_H

#import <CFramework/CFramework.h>
#import <CoreGraphicsFramework/CoreGraphicsFramework.h>

#if C_TARGET_OS_APPLE

#import <UIKit/UIKit.h>

#endif

C_ASSUME_NONNULL_BEGIN

@interface UIImage (Addition)

/**
 * The underlying Quartz image data.
 *
 * If the image data has been purged because of memory constraints, invoking this method forces that data to be loaded back into memory. Reloading the image data may incur a performance penalty.
 *
 * If the ``UIImage`` object was initialized using a ``CoreImageImage`` object, the value of the property is ``naught``.
 */
@property (nonatomic, assign, nullable, readonly) CoreGraphicsImage coreGraphicsImage;

@end

C_ASSUME_NONNULL_END

#endif
