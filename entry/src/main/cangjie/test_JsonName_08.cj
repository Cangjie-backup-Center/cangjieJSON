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
class JsonNameTest {
    @TestCase
    func useOldName() {
        try{
            @ExpectThrows[JsonFieldNotExist](NewNameClass.fromJson(getFuzzString()))
        }catch(e:Exception){
        }
    }

    @TestCase
    func useNewName() {
        try{
            NewNameClass.fromJson(getFuzzString())
        }catch(e:Exception){
        }


    }

    @TestCase
    func structUseOldName() {
        try{
             @ExpectThrows[JsonFieldNotExist](NewNameStruct.fromJson(getFuzzString()))
        }catch(e:Exception){
        }

    }

    @TestCase
    func structUseNewName() {
        try{
            NewNameStruct.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }
}
