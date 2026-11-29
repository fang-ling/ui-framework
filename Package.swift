// swift-tools-version: 6.3

//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//
//
//  Package.swift
//  ui-framework
//
//  Created by Fang Ling on 2025/12/28.
//
//  This source file is part of the UIFramework open source project
//
//  Copyright (c) 2025-2026 Fang Ling <fangling@fangl.ing>
//  Licensed under Apache License v2.0
//
//  See LICENSE for license information
//
//  SPDX-License-Identifier: Apache-2.0
//
//===----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------===//

import PackageDescription

let package = Package(
  name: "ui-framework",
  platforms: [.iOS(.v17)],
  products: [
    .library(name: "UIFramework", targets: ["UIFramework"])
  ],
  dependencies: [
    .package(url: "https://github.com/fang-ling/c-framework.git", from: "0.0.0-snapshot.0"),
    .package(url: "https://github.com/fang-ling/core-graphics-framework.git", from: "0.0.0-snapshot.0"),
    .package(url: "https://github.com/fang-ling/foundation-framework.git", from: "0.0.0-snapshot.0"),
    .package(url: "https://git.fangling.dev/fangling/objective-c-framework.git", from: "0.0.0-snapshot.0")
  ],
  targets: [
    .target(
      name: "UIFramework",
      dependencies: [
        .product(name: "CFramework", package: "c-framework"),
        .product(name: "CoreGraphicsFramework", package: "core-graphics-framework"),
        .product(name: "FoundationFramework", package: "foundation-framework"),
        .product(name: "ObjectiveCFramework", package: "objective-c-framework")
      ],
      publicHeadersPath: "Includes",
      cSettings: [
        .headerSearchPath("InternalIncludes")
      ]
    )
  ]
)
