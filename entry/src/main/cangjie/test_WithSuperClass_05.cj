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
class WithSuperClassTest {
    @TestCase
    func withSuperClassEnabled() {
        let input: String = #"{"a":123,"b":"hello"}"#
        let c = ChildNotMarkParent.fromJson(input)
        // 父类中的成员变量不会被反序列化
        @Assert(c.a, 1)
        @Assert(c.b, "hello")
        // 父类中的成员变量也不会被序列化
        @Assert(c.toJson(), #"{"b":"hello"}"#)
        Hilog.error(0,"cjjson","ok7")
    }

    @TestCase
    func withSuperClassDisabled() {
        let input: String = #"{"a":123,"b":"hello"}"#
        let c = ChildMarkParent.fromJson(input)
        // 父类中的成员变量会被反序列化
        @Assert(c.a, 123)
        @Assert(c.b, "hello")
        // 父类中的成员变量也会被序列化
        @Assert(c.toJson(), input)
        Hilog.error(0,"cjjson","ok8")
    }
}
