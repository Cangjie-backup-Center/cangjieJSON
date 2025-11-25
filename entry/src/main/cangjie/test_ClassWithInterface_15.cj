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
class ClassWithInterfaceTest {
    @TestCase
    func classWithIJsonAdapter() {
        let input: String = #"{"a": 123}"#
        let obj = ClassWithIJsonAdapter.fromJson(input)
        @Assert(obj.a, 123)
        Hilog.error(0,"cjjson","ok41")
    }

    @TestCase
    func classWithEqutable() {
        let input: String = #"{"a": 123, "b": "hello"}"#
        let obj = ClassWithEqutable.fromJson(input)
        let target = ClassWithEqutable(123, "hello")
        @Assert(obj == target)
        Hilog.error(0,"cjjson","ok42")
    }
}
