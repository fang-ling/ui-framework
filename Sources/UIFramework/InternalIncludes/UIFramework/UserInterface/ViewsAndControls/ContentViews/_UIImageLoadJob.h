/*===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===*
 *
 *  _UIImageLoadJob.h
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

#ifndef _UI_IMAGE_LOAD_JOB_H
#define _UI_IMAGE_LOAD_JOB_H

#import <UIFramework/UserInterface/ViewsAndControls/ContentViews/_UIImageLoadTask.h>

#import <CFramework/CFramework.h>
#import <CoreGraphicsFramework/CoreGraphicsFramework.h>
#import <FoundationFramework/FoundationFramework.h>
#import <ObjectiveCFramework/ObjectiveCFramework.h>

C_ASSUME_NONNULL_BEGIN

@interface _UIImageLoadJob: ObjectiveCObject

@property (nonatomic, copy, nonnull, readwrite) FoundationString* _key;

@property (nonatomic, copy, nonnull, readwrite) FoundationURL* _url;

@property (nonatomic, assign, readwrite) CoreGraphicsSize _preferredThumbnailSize;

@property (nonatomic, strong, nonnull, readwrite) FoundationMutableArray<_UIImageLoadTask*>* _tasks;

@property (nonatomic, strong, nonnull, readwrite) FoundationURLSessionDataTask* _dataTask;

@end

C_ASSUME_NONNULL_END

#endif
