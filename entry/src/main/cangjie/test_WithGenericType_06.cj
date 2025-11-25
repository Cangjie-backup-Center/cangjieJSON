/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
// 3rd_party_lib:cangjieJSON/target/release/cjjson
package ohos_app_cangjie_entry

import std.unittest.*
import std.unittest.testmacro.*
import cjjson.*
import cjjson.macros.*




@Test
class WithGenericTypeTest {
    let input = #"{"a":123,"data":{"d1":100,"d2":200}}"#

    @TestCase
    func classUsingWithGenericType() {
        let obj = GenericNotMark<SimpleData>.fromJson(input)
        @Assert(obj.data.isNone())
        @Assert(obj.toJson(), #"{"a":123}"#)
        Hilog.error(0,"cjjson","ok9")
    }

    @TestCase
    func classNotUsingWithGenericType() {
        let obj = GenericMark<SimpleData>.fromJson(input)
        @Assert(obj.data.isSome())
        @Assert(obj.toJson(), input)
        Hilog.error(0,"cjjson","ok10")
    }

    @TestCase
    func structUsingWithGenericType() {
        let obj = GenericStructNotMark<SimpleData>.fromJson(input)
        @Assert(obj.data.isNone())
        @Assert(obj.toJson(), #"{"a":123}"#)
        Hilog.error(0,"cjjson","ok11")
    }

    @TestCase
    func structNotUsingWithGenericType() {
        let obj = GenericStructMark<SimpleData>.fromJson(input)
        @Assert(obj.data.isSome())
        @Assert(obj.toJson(), input)
        Hilog.error(0,"cjjson","ok12")
    }
}
