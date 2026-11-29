/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageLoadJob.m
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

#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoadJob.h"

C_ASSUME_NONNULL_BEGIN

@implementation _UIImageLoadJob

- (instancetype)init {
  if (!(self = [super init])) {
    return naught;
  }

  self._tasks = [FoundationMutableArray array];

  return self;
}

@end

C_ASSUME_NONNULL_END
