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
class JsonIgnoreNullTest {
    @TestCase
    func useNullValue() {
        let input = #"{"a":1,"b":null,"c":"ccc","d":[4,5,6],"e":null}"#
        let obj = IgnoreNullClass.fromJson(input)
        @Assert(obj.a, 1)
        @Assert(obj.b.isNone())
        @Assert(obj.c.getOrThrow(), "ccc")
        @Assert(obj.d.isSome())
        let arr = obj.d.getOrThrow()
        @Assert(arr[0], 4)
        @Assert(arr[1], 5)
        @Assert(arr[2], 6)
        @Assert(obj.e.isNone())
        Hilog.error(0,"cjjson","ok23")
    }

    @TestCase
    func missValue() {
        let input = #"{"a":1}"#
        let obj = IgnoreNullClass.fromJson(input)
        @Assert(obj.a, 1)
        @Assert(obj.b.isNone())
        @Assert(obj.c.isNone())
        @Assert(obj.d.isNone())
        @Assert(obj.e.isNone())
        Hilog.error(0,"cjjson","ok24")
    }

    @TestCase
    func toJson() {
        let obj = IgnoreNullClass()
        obj.a = 123
        obj.b = None
        obj.c = "hello"
        obj.d = None
        obj.e = ArrayList(["cangjie", "world"])
        let expectJson = #"{"a":123,"c":"hello","e":["cangjie","world"]}"#
        @Assert(obj.toJson(), expectJson)
        Hilog.error(0,"cjjson","ok25")
    }

    @TestCase
    func structUseNullValue() {
        let input = #"{"a":1,"b":null,"c":"ccc","d":[4,5,6],"e":null}"#
        let obj = IgnoreNullStruct.fromJson(input)
        @Assert(obj.a, 1)
        @Assert(obj.b.isNone())
        @Assert(obj.c.getOrThrow(), "ccc")
        @Assert(obj.d.isSome())
        let arr = obj.d.getOrThrow()
        @Assert(arr[0], 4)
        @Assert(arr[1], 5)
        @Assert(arr[2], 6)
        @Assert(obj.e.isNone())
        Hilog.error(0,"cjjson","ok26")
    }

    @TestCase
    func structMissValue() {
        let input = #"{"a":1}"#
        let obj = IgnoreNullStruct.fromJson(input)
        @Assert(obj.a, 1)
        @Assert(obj.b.isNone())
        @Assert(obj.c.isNone())
        @Assert(obj.d.isNone())
        @Assert(obj.e.isNone())
        Hilog.error(0,"cjjson","ok27")
    }

    @TestCase
    func structToJson() {
        var obj = IgnoreNullStruct()
        obj.a = 123
        obj.b = None
        obj.c = "hello"
        obj.d = None
        obj.e = ArrayList(["cangjie", "world"])
        let expectJson = #"{"a":123,"c":"hello","e":["cangjie","world"]}"#
        @Assert(obj.toJson(), expectJson)
        Hilog.error(0,"cjjson","ok28")
    }
}
