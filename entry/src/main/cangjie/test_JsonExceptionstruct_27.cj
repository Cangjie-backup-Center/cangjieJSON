/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
// 3rd_party_lib:cangjieJSON/target/release/cjjson
package ohos_app_cangjie_entry

import std.unittest.*
import std.unittest.testmacro.*
import cjjson.*
import cjjson.macros.*
import std.collection.*


@Test
func AnyType_BasicTest5() {
    let input = #"
    {
        "data": {
            "bool_value": true,
        }
    }"# 
    @AssertThrows[JsonException](AnyTypeExample.fromJson(input))
    Hilog.error(0,"cjjson","ok64")
}
