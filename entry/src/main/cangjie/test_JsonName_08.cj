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
class JsonNameTest {
    @TestCase
    func useOldName() {
        let input = #"{"name":"123"}"#
        @ExpectThrows[JsonFieldNotExist](NewNameClass.fromJson(input))
        Hilog.error(0,"cjjson","ok15")
    }

    @TestCase
    func useNewName() {
        let input = #"{"newName":"123"}"#
        let obj = NewNameClass.fromJson(input)
        @Assert(obj.name, "123")
        Hilog.error(0,"cjjson","ok16")
    }

    @TestCase
    func structUseOldName() {
        let input = #"{"name":"123"}"#
        @ExpectThrows[JsonFieldNotExist](NewNameStruct.fromJson(input))
        Hilog.error(0,"cjjson","ok17")
    }

    @TestCase
    func structUseNewName() {
        let input = #"{"newName":"123"}"#
        let obj = NewNameStruct.fromJson(input)
        @Assert(obj.name, "123")
        Hilog.error(0,"cjjson","ok18")
    }
}
