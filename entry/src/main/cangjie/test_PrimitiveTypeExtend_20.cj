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

@Test
class PrimitiveTypeExtendTest {
    @TestCase
    func stringConvert() {
        try{
            String.fromJson(getFuzzString())
        }catch (e:Exception){
        }
        return
    }

    @TestCase
    func intConvert() {
        try{
            Int64.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
        return
    }

    @TestCase
    func floatConvert() {
        try{
            Float64.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
        return
    }

    @TestCase
    func boolConvert() {
        try{
            Bool.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
        return
    }

    @TestCase
    func optionConvert() {
//        let value = Option<Int64>.fromJson(Option<Int64>.None.toJson())
//        @Assert(value, None)
        try{
            Option<Int64>.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
        return
    }
}
