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
class GenericClassTest {
    @TestCase
    func genericChild() {
        let input = #"{"parentData":{"d1":1,"d2":2},"childData":{"d1":11,"d2":22}}"#
        let c = GenericChild<SimpleData>.fromJson(input)

        @Assert(c.parentData.getOrThrow().d1, 1)
        @Assert(c.parentData.getOrThrow().d2, 2)
        @Assert(c.childData.getOrThrow().d1, 11)
        @Assert(c.childData.getOrThrow().d2, 22)
        Hilog.error(0,"cjjson","ok45")
    }
}
