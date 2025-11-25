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
class NestedStructTest {
    @TestCase
    func fromJson() {
        let input = #"
        {
            "data": { "code":123, "message":"hello" },
            "optData": null,
            "array": [
                { "code":1, "message": "hello" },
                { "code":2, "message": "cangjie" },
                { "code":3, "message": "!"}
            ],
            "map": {
                "key1": { "code":10, "message":"value1" },
                "key2": { "code":11, "message":"value2" }
            }
        }
        "#
        let ns = NestedSimpleStruct.fromJson(input)
        @Assert(ns.data.code, 123)
        @Assert(ns.data.message, "hello")
        @Assert(ns.optData.isNone())
        @Assert(ns.array[0].code == 1 && ns.array[0].message == "hello")
        @Assert(ns.array[1].code == 2 && ns.array[1].message == "cangjie")
        @Assert(ns.array[2].code == 3 && ns.array[2].message == "!")
        @Assert(ns.map.contains("key1"))
        @Assert(ns.map.contains("key2"))
        let value1 = ns.map.get("key1").getOrThrow()
        let value2 = ns.map.get("key2").getOrThrow()
        @Assert(value1.code == 10 && value1.message == "value1")
        @Assert(value2.code == 11 && value2.message == "value2")
        Hilog.error(0,"cjjson","ok48")
    }

    @TestCase
    func toJson() {
        var ns = NestedSimpleStruct()
        ns.data = SimpleStruct(1, "hello")
        ns.optData = SimpleStruct(2, "cangjie")
        ns.array = [SimpleStruct(3, "333"), SimpleStruct(4, "444")]
        ns.map = HashMap([("key1", SimpleStruct(5, "555"))])
        let expectJson = #"{"data":{"code":1,"message":"hello"},"optData":{"code":2,"message":"cangjie"},"array":[{"code":3,"message":"333"},{"code":4,"message":"444"}],"map":{"key1":{"code":5,"message":"555"}}}"#
        @Assert(ns.toJson(), expectJson)
        Hilog.error(0,"cjjson","ok49")
    }
}
