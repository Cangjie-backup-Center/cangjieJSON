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
class WithGenericTypeTest {

    @TestCase
    func classUsingWithGenericType() {
        try{
            GenericNotMark<SimpleData>.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }

    @TestCase
    func classNotUsingWithGenericType() {
        try{
            GenericMark<SimpleData>.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }

    @TestCase
    func structUsingWithGenericType() {
        try{
            GenericStructNotMark<SimpleData>.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }

    @TestCase
    func structNotUsingWithGenericType() {
        try{
            GenericStructMark<SimpleData>.fromJson(getFuzzString())
        }catch(e:Exception){
        }
    }
}
