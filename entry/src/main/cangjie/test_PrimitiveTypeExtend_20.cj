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
class PrimitiveTypeExtendTest {
    @TestCase
    func stringConvert() {
        let value = String.fromJson("hello".toJson())
        @Assert(value, "hello")
        Hilog.error(0,"cjjson","ok50")
    }

    @TestCase
    func intConvert() {
        let value = Int64.fromJson(123.toJson())
        @Assert(value, 123)
        Hilog.error(0,"cjjson","ok51")
    }

    @TestCase
    func floatConvert() {
        let value = Float64.fromJson(3.125.toJson())
        @Assert(value, 3.125)
        Hilog.error(0,"cjjson","ok52")
    }

    @TestCase
    func boolConvert() {
        let value = Bool.fromJson(true.toJson())
        @Assert(value, true)
        Hilog.error(0,"cjjson","ok53")
    }

    @TestCase
    func optionConvert() {
//        let value = Option<Int64>.fromJson(Option<Int64>.None.toJson())
//        @Assert(value, None)

        let value2 = Option<Int64>.fromJson(123.toJson())
        @Assert(value2.getOrThrow(), 123)
        Hilog.error(0,"cjjson","ok54")
    }
}
