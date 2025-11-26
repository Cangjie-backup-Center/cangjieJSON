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
internal import ohos.hilog.Hilog



@Test
class BasicClassTest {
    @TestCase
    func fromJson() {
        try{
            BasicClass.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
    }
}
