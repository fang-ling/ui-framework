/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageViewLoadTaskAssociatedObject.h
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

#ifndef _UI_IMAGE_VIEW_LOAD_TASK_ASSOCIATED_OBJECT_H
#define _UI_IMAGE_VIEW_LOAD_TASK_ASSOCIATED_OBJECT_H

#import <UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoadTask.h>

#import <CFramework/CFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

C_ASSUME_NONNULL_BEGIN

@interface _UIImageViewLoadTaskAssociatedObject: ObjectiveCObject

@property (nonatomic, strong, nonnull, readonly) _UIImageLoadTask* _task;

- (instancetype)_initWithTask:(_UIImageLoadTask*)task;

@end

C_ASSUME_NONNULL_END

#endif
