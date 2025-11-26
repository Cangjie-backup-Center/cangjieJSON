/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
// 3rd_party_lib:cangjieJSON/target/release/cjjson
package ohos_app_cangjie_entry

import std.unittest.*
import std.unittest.testmacro.*
import cjjson.*
import std.collection.*

@Test
class JsonValueExtendTest {
    @TestCase
    func checkKind() {
        try{
            JsonValue.fromStr(getFuzzString())
        }catch (e:Exception) {
        }
    }



    @TestCase
    func invalidSetAndGet() {
        try{
            JsonString(getFuzzString())
        }catch (e:Exception) {
        }
    }
}
