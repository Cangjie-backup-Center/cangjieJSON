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
class PrivateFieldTest {
    let input = #"{"code":123,"message":"hello"}"#

    @TestCase
    func classAllowPrivateFields() {
        let obj = ClassWithPrivateField.fromJson(input)
        @Assert(obj.getCode(), 123)
        @Assert(obj.msg, "hello")
        Hilog.error(0,"cjjson","ok55")
    }

    @TestCase
    func structAllowPrivateFields() {
        let obj2 = StructWithPrivateField.fromJson(input)
        @Assert(obj2.getCode(), 123)
        @Assert(obj2.msg, "hello")
        Hilog.error(0,"cjjson","ok56")
    }
}
