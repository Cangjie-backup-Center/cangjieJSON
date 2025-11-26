/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2025. All rights reserved.
 */
// 3rd_party_lib:cangjieJSON/target/release/cjjson
package ohos_app_cangjie_entry

import cjjson.*
import cjjson.macros.*
import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*


@Test
public class TestBasic3 {
    @TestCase
    func tofromJsonValue() {
        try{
            let obj = Basic.fromJson(getFuzzString())  // JSON 字符串反序列化为 Basic 对象
        }catch (e:Exception) {
        }
    }
 }



