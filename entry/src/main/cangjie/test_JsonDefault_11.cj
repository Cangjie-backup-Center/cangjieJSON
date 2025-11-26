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
class JsonDefaultTest {
    let input1 = #"{"a":"aaa","c":{"code":0, "message":"ok"}}"# // a、c 有值
    let input2 = #"{"b":"bbb","d":{"code":0, "message":"ok"}}"# // b、d 有值

    @TestCase
    func testClass() {
        try{
           JsonDefaultClass.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
    }

    @TestCase
    func testStruct() {
        try{
           JsonDefaultStruct.fromJson(getFuzzString())
        }catch (e:Exception) {
        }
    }
}
