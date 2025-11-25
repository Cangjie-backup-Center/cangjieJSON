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
class JsonIgnoreTest {
    let input = #"{"a":"aaa","b":[1,2,3],"c":456}"#

    @TestCase
    func fromJson() {
        let ic = IgnoreClass.fromJson(input)
        @Assert(ic.a, "")
        @Assert(ic.b.size, 0)
        @Assert(ic.c, 456)
        Hilog.error(0,"cjjson","ok19")
    }

    @TestCase
    func toJson() {
        let ic = IgnoreClass()
        ic.a = "aaa"
        ic.b = ArrayList([1, 2, 3])
        ic.c = 456
        let expectJson = #"{"c":456}"#
        @Assert(ic.toJson(), expectJson)
        Hilog.error(0,"cjjson","ok20")
    }

    @TestCase
    func structFromJson() {
        let obj = IgnoreStruct.fromJson(input)
        @Assert(obj.a, "")
        @Assert(obj.b.size, 0)
        @Assert(obj.c, 456)
        Hilog.error(0,"cjjson","ok21")
    }

    @TestCase
    func structToJson() {
        var obj = IgnoreStruct()
        obj.a = "aaa"
        obj.b = ArrayList([1, 2, 3])
        obj.c = 456
        let expectJson = #"{"c":456}"#
        @Assert(obj.toJson(), expectJson)
        Hilog.error(0,"cjjson","ok22")
    }
}
