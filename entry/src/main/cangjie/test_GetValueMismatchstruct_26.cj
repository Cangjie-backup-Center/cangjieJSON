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
func AnyType_BasicTest4() {
    let input = #"
    {
        "data": {
            "bool_value": true
        }
    }"#
    let obj = AnyTypeExample.fromJson(input)

    let bool_value = obj.data.get("bool_value").getOrThrow()
    @AssertThrows[JsonGetValueException](bool_value.getValue<String>())
    Hilog.error(0,"cjjson","ok63")
}
