/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
// 3rd_party_lib:cangjieJSON/target/release/cjjson
package ohos_app_cangjie_entry

import cjjson.*
import cjjson.macros.*
import std.collection.*
import std.unittest.*
import std.unittest.testmacro.*
import stdx.encoding.json.*

@Test
class JsonKindTest {
    @TestCase
    func jsonKindObj() {
        var jobj = JsonObject()
        jobj.put("a", JsonString("jjjjjj"))
        jobj.put("b", JsonInt(123))
        var kind = jobj.kind().toString()
        @Assert(kind,"JSON Object")
        Hilog.error(0,"cjjson","ok32")
    }

    @TestCase
    func jsonKindInt() {
        var jint = JsonInt(123)
        var kind = jint.kind().toString()
        @Assert(kind,"JSON Int")
        Hilog.error(0,"cjjson","ok33")
    }

    @TestCase
    func jsonKindFloat() {
        var jfloat = JsonFloat(123.12)
        var kind = jfloat.kind().toString()
        @Assert(kind,"JSON Float")
        Hilog.error(0,"cjjson","ok34")
    }

    @TestCase
    func jsonKindBool() {
        var jbool = JsonBool(true)
        var kind = jbool.kind().toString()
        @Assert(kind,"JSON Bool")
        Hilog.error(0,"cjjson","ok35")
    }

    @TestCase
    func jsonKindNull() {
        var jnull = JsonNull()
        var kind = jnull.kind().toString()
        @Assert(kind,"JSON null")
        Hilog.error(0,"cjjson","ok36")
    }

    @TestCase
    func jsonKindArray() {
        var jarray = JsonArray()
        jarray.add(JsonInt(123))
        jarray.add(JsonFloat(123.12))
        jarray.add(JsonBool(true))
        var kind = jarray.kind().toString()
        @Assert(kind,"JSON Array")
        Hilog.error(0,"cjjson","ok37")
    }
}
