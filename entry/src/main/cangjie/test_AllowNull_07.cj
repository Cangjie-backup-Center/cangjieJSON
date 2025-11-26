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
class AllowNullTest {
    // 其中，字段 a 缺失，字段 b 为 null 值，期望反序列化后返回默认值。
    @TestCase
    func classAllowNull() {
        try{
            AllowNullClass.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }

    @TestCase
    func structAllowNull() {
        try{
            AllowNullStruct.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }
}
