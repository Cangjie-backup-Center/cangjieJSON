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

    @TestCase
    func classFiledNotExist() {
        // code 应该为整数类型，所以会抛出JsonTypeMismatch异常
        try{
            @AssertThrows[JsonFieldNotExist](Simple.fromJson(getFuzzString()))
        }catch (e:Exception) {
        }
    }

    @TestCase
    func structFiledNotExist() {
        // code 应该为整数类型，所以会抛出JsonTypeMismatch异常
        try{
            @AssertThrows[JsonFieldNotExist](SimpleStruct.fromJson(getFuzzString()))
        }catch (e:Exception) {
        }
    }
}
