/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  UIImage+Addition.m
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

#import "UIFramework/GraphicsDrawingAndPrinting/ImagesAndPDF/Representations/UIImage+Addition.h"

C_ASSUME_NONNULL_BEGIN

@implementation UIImage (Addition)

- (nullable CoreGraphicsImage)coreGraphicsImage {
  return self.CGImage;
}

@end

C_ASSUME_NONNULL_END
