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
class NameMismatchTest {
    let input = #"{"codes":"hello","message":"canjgie"}"#

    @TestCase
    func classFiledNotExist() {
        // code 应该为整数类型，所以会抛出JsonTypeMismatch异常
        @AssertThrows[JsonFieldNotExist](Simple.fromJson(input))
        Hilog.error(0,"cjjson","ok59")
    }

    @TestCase
    func structFiledNotExist() {
        // code 应该为整数类型，所以会抛出JsonTypeMismatch异常
        @AssertThrows[JsonFieldNotExist](SimpleStruct.fromJson(input))
        Hilog.error(0,"cjjson","ok60")
    }
}
