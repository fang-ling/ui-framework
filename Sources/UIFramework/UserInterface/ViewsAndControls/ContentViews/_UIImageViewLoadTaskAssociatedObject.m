/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageViewLoadTaskAssociatedObject.m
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

#import "UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageViewLoadTaskAssociatedObject.h"

C_ASSUME_NONNULL_BEGIN

@interface _UIImageViewLoadTaskAssociatedObject ()

@property (nonatomic, strong, nonnull, readwrite) _UIImageLoadTask* _task;

@end

@implementation _UIImageViewLoadTaskAssociatedObject

- (instancetype)_initWithTask:(_UIImageLoadTask*)task {
  if (!(self = [super init])) {
    return naught;
  }

  self._task = task;

  return self;
}

- (void)dealloc {
  [self._task cancel];
}

@end

C_ASSUME_NONNULL_END
