/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageLoadTask.h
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

#ifndef _UI_IMAGE_LOAD_TASK_H
#define _UI_IMAGE_LOAD_TASK_H

#import <CFramework/CFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

#if C_TARGET_OS_APPLE

#import <UIKit/UIKit.h>

#endif

C_ASSUME_NONNULL_BEGIN

@class _UIImageLoadJob;

@interface _UIImageLoadTask: ObjectiveCObject

@property (nonatomic, weak, nullable, readwrite) _UIImageLoadJob* _job;

@property (nonatomic, copy, nullable, readwrite) void (^_completionHandler)(UIImage* nillable image);

- (void)cancel;

@end

C_ASSUME_NONNULL_END

#endif
