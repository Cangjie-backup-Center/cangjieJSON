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
public class TestBasic4 {
    @TestCase
    func tofromJsonValue() {
        let input: String = #"
        {
            "a": 123,
            "b": "bbbbb",
            "c": null,
            "d": [1,2,3],
            "e": ["s1","s2","s3"],
            "f": {
                "f1":123,
                "f2":456
            }
        }"#
        let obj = Basic2.fromJson(input)  // JSON 字符串反序列化为 Basic2 对象
        let jsonValue:JsonValue = obj.toJsonValue()
        let obj2 = Basic2.fromJsonValue(jsonValue)
        @Assert(obj2.a, obj.a)
        @Assert(obj2.b, obj.b)
        @Assert(obj2.c.isNone())
        @Assert(obj2.d.size,3)
        @Assert(obj2.d[0],1)
        @Assert(obj2.d[1],2)
        @Assert(obj2.d[2],3)
        @Assert(obj2.e.size,3)
        @Assert(obj2.e[0],"s1")
        @Assert(obj2.e[1],"s2")
        @Assert(obj2.e[2],"s3")
        @Assert(obj2.f.size,2)
        @Assert(obj2.f.contains("f1"))
        @Assert(obj2.f.contains("f2"))
        @Assert(obj2.f.get("f1").getOrThrow(),123)
        @Assert(obj2.f.get("f2").getOrThrow(),456)
        Hilog.error(0,"cjjson","ok6")
    }
 }



