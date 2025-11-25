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
class StructWithInterfaceTest {
    @TestCase
    func structWithIJsonAdapter() {
        let input: String = #"{"a": 123}"#
        let obj = StructWithIJsonAdapter.fromJson(input)
        @Assert(obj.a, 123)
        Hilog.error(0,"cjjson","ok57")
    }

    @TestCase
    func structWithEqutable() {
        let input: String = #"{"a": 123, "b": "hello"}"#
        let obj = StructWithEqutable.fromJson(input)
        let target = StructWithEqutable(123, "hello")
        @Assert(obj == target)
        Hilog.error(0,"cjjson","ok58")
    }
}
