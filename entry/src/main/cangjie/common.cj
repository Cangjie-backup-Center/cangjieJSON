/**
 * Created on 2025/11/24
 */
package ohos_app_cangjie_entry
import cjjson.macros.*
import cjjson.*
import std.collection.*

// 支持多种类型
@JsonAdapter
public class BasicClass {
    // 支持所有整数类型
    public var i8: Int8 = 0
    public var i16: Int16 = 0
    public var i32: Int32 = 0
    public var i64: Int64 = 0
    public var u8: UInt8 = 0
    public var u16: UInt16 = 0
    public var u32: UInt32 = 0
    public var u64: UInt64 = 0

    // 支持所有的整数类型
    public var f16: Float16 = 0.0
    public var f32: Float32 = 0.0
    public var f64: Float64 = 0.0

    // 支持Bool类型
    public var b: Bool = false

    // 支持String类型
    public var str: String = ""

    // 支持Option类型
    public var optNone: ?String = None
    public var optSome: ?Int64 = None

    // 支持 Array、ArrayList、HashSet类型（对应JSON Array）
    public var arr: Array<Int64> = Array()
    public var arrList: ArrayList<String> = ArrayList()
    public var hashSet: HashSet<Int64> = HashSet()

    // 支持 HashMap 类型（对应JSON Object类型）
    public var hashMap: HashMap<String, String> = HashMap()

    // 支持 AnyType 类型（对应任意的JSON值）
    public var any: AnyType = AnyType()
}

@JsonAdapter
public struct BasicStruct {
    // 支持所有整数类型
    public var i8: Int8 = 0
    public var i16: Int16 = 0
    public var i32: Int32 = 0
    public var i64: Int64 = 0
    public var u8: UInt8 = 0
    public var u16: UInt16 = 0
    public var u32: UInt32 = 0
    public var u64: UInt64 = 0

    // 支持所有的整数类型
    public var f16: Float16 = 0.0
    public var f32: Float32 = 0.0
    public var f64: Float64 = 0.0

    // 支持Bool类型
    public var b: Bool = false

    // 支持String类型
    public var str: String = ""

    // 支持Option类型
    public var optNone: ?String = None
    public var optSome: ?Int64 = None

    // 支持 Array、ArrayList、HashSet类型（对应JSON Array）
    public var arr: Array<Int64> = Array()
    public var arrList: ArrayList<String> = ArrayList()
    public var hashSet: HashSet<Int64> = HashSet()

    // 支持 HashMap 类型（对应JSON Object类型）
    public var hashMap: HashMap<String, String> = HashMap()

    // 支持 AnyType 类型（对应任意的JSON值）
    public var any: AnyType = AnyType()
}


@JsonAdapter
public class Basic {
    public var a: Int64 = 0
    public var b: String = ""
    public var c: ?String = None
    public var d: Array<Int64> = Array<Int64>()
    public var e: ArrayList<String> = ArrayList<String>()
    public var f: HashMap<String, Int64> = HashMap<String, Int64>()
}

@JsonAdapter
public struct Basic2 {
    public var a: Int64 = 0
    public var b: String = ""
    public var c: ?String = None
    public var d: Array<Int64> = Array<Int64>()
    public var e: ArrayList<String> = ArrayList<String>()
    public var f: HashMap<String, Int64> = HashMap<String, Int64>()
}


//5

// 定义一个父类
@JsonAdapter
public open class Parent {
    public var a: Int64 = 1
}

// 子类存在父类，但未使用 withSuperClass 属性，则父类中的成员变量不会被序列化和反序列化
@JsonAdapter
public class ChildNotMarkParent <: Parent {
    public var b: String = ""
}

// 子类存在父类，且使用了 withSuperClass 属性，则父类中的成员变量会被序列化和反序列化
@JsonAdapter[withSuperClass = Parent]
public class ChildMarkParent <: Parent {
    public var b: String = ""
}

//6

// 泛型类，未使用 withGenericType 属性，
@JsonAdapter
public class GenericNotMark<T> {
    public var a: Int64 = 0

    @JsonIgnore
    public var data: ?T = None
}

// 泛型类，使用了 withGenericType 属性
@JsonAdapter[withGenericType = T]
public class GenericMark<T> {
    public var a: Int64 = 0
    public var data: ?T = None
}

@JsonAdapter
public class SimpleData {
    public var d1: Int64 = 0
    public var d2: Int64 = 0
}

// 泛型结构体，未使用 withGenericType 属性，
@JsonAdapter
public struct GenericStructNotMark<T> {
    public var a: Int64 = 0

    @JsonIgnore
    public var data: ?T = None
}

// 泛型结构体，使用了 withGenericType 属性
@JsonAdapter[withGenericType = T]
public struct GenericStructMark<T> {
    public var a: Int64 = 0
    public var data: ?T = None
}

//7
@JsonAdapter[allowNull]
public class AllowNullClass {
    public var a: String = "default"
    public var b: String = "default"
    public var c: String = ""
}

@JsonAdapter[allowNull]
public struct AllowNullStruct {
    public var a: String = "default"
    public var b: String = "default"
    public var c: String = ""
}

//8
@JsonAdapter
public class NewNameClass {
    @JsonName["newName"]
    public var name: String = ""
}

@JsonAdapter
public struct NewNameStruct {
    @JsonName["newName"]
    public var name: String = ""
}

//9

@JsonAdapter
public class IgnoreClass {
    @JsonIgnore
    public var a: String = ""
    @JsonIgnore
    public var b: ArrayList<Int64> = ArrayList<Int64>()

    public var c: Int64 = 0
}

@JsonAdapter
public struct IgnoreStruct {
    @JsonIgnore
    public var a: String = ""
    @JsonIgnore
    public var b: ArrayList<Int64> = ArrayList<Int64>()

    public var c: Int64 = 0
}

@JsonAdapter
public class IgnoreNullClass {
    @JsonIgnoreNull
    public var a: Int64 = 0

    @JsonIgnoreNull
    public var b: Option<Int64> = 0

    @JsonIgnoreNull
    public var c: Option<String> = ""

    @JsonIgnoreNull
    public var d: Option<ArrayList<Int64>> = None

    @JsonIgnoreNull
    public var e: Option<ArrayList<String>> = None
}

@JsonAdapter
public struct IgnoreNullStruct {
    @JsonIgnoreNull
    public var a: Int64 = 0

    @JsonIgnoreNull
    public var b: Option<Int64> = 0

    @JsonIgnoreNull
    public var c: Option<String> = ""

    @JsonIgnoreNull
    public var d: Option<ArrayList<Int64>> = None

    @JsonIgnoreNull
    public var e: Option<ArrayList<String>> = None
}

@JsonAdapter
public class Simple {
    public var code: Int64 = 0
    public var message: String = ""

    public init() {}
    public init(code: Int64, message: String) {
        this.code = code
        this.message = message
    }
}

@JsonAdapter
public struct SimpleStruct {
    public var code: Int64 = 0
    public var message: String = ""

    public init() {}
    public init(code: Int64, message: String) {
        this.code = code
        this.message = message
    }
}

@JsonAdapter
public class JsonDefaultClass {
    @JsonDefault
    public var a: String = "default"
    @JsonDefault
    public var b: ?String = "default"
    @JsonDefault
    public var c: Simple = Simple(404, "error")
    @JsonDefault
    public var d: ?Simple = None
}

@JsonAdapter
public struct JsonDefaultStruct {
    @JsonDefault
    public var a: String = "default"
    @JsonDefault
    public var b: ?String = "default"
    @JsonDefault
    public var c: SimpleStruct = SimpleStruct(404, "error")
    @JsonDefault
    public var d: ?SimpleStruct = None
}

@JsonAdapter
public class AnyTypeExample {
    public var data: HashMap<String, AnyType> = HashMap()
}

@JsonAdapter
public class MyObject {
    public var a: Int64 = 0
    public var b: String = ""
    public var c: ?AnyType = None
}

// 如果手动添加了 `IJsonAdapter<T>` 的父接口，不影响 @JsonAdapter 的使用。
@JsonAdapter
public class ClassWithIJsonAdapter <: IJsonAdapter<ClassWithIJsonAdapter> {
    public var a: Int64 = 0
}

// 如果类实现了其他接口，也不影响 @JsonAdapter 的使用。
@JsonAdapter
public class ClassWithEqutable <: Equatable<ClassWithEqutable> {
    public var a: Int64 = 0
    public var b: String = ""

    public init() {}

    public init(a: Int64, b: String) {
        this.a = a
        this.b = b
    }

    public operator func ==(right: ClassWithEqutable): Bool {
        return this.a == right.a && this.b == right.b
    }

    public operator func !=(right: ClassWithEqutable): Bool {
        return this.a != right.a || this.b != right.b
    }
}

// 泛型父类，并使用 withGenericType 属性标记泛型
@JsonAdapter[withGenericType = T]
public open class GenericParent<T> {
    public var parentData: ?T = None
}

// 泛型子类，继承了泛型父类
@JsonAdapter[withSuperClass = GenericParent<T> ; withGenericType = T]
public class GenericChild<T> <: GenericParent<T> {
    public var childData: ?T = None
}

// 在其他 @JsonAdapter 修饰的类中，可以使用 Simple 作为成员变量类型，或者 Array、ArrayList、HashSet、HashMap 的泛型类型。
@JsonAdapter
public class NestedSimple {
    public var data: Simple = Simple()
    public var optData: Option<Simple> = None
    public var array: Array<Simple> = Array()
    public var map: HashMap<String, Simple> = HashMap()
}

// 在其他 @JsonAdapter 修饰的 struct 中，可以使用 SimpleStruct 作为成员变量类型，或者 Array、ArrayList、HashSet、HashMap 的泛型类型。
@JsonAdapter
public struct NestedSimpleStruct {
    public var data: SimpleStruct = SimpleStruct()
    public var optData: Option<SimpleStruct> = None
    public var array: Array<SimpleStruct> = Array()
    public var map: HashMap<String, SimpleStruct> = HashMap()
}

@JsonAdapter
public class ClassWithPrivateField {
    private var code: Int64 = 0
    private var message: String = ""

    public func getCode(): Int64 {
        return code
    }

    public prop msg: String {
        get() {
            return message
        }
    }
}

@JsonAdapter
public struct StructWithPrivateField {
    private var code: Int64 = 0
    private var message: String = ""

    public func getCode(): Int64 {
        return code
    }

    public prop msg: String {
        get() {
            return message
        }
    }
}


// 如果手动添加了 `IJsonAdapter<T>` 的父接口，不影响 @JsonAdapter 的使用。
@JsonAdapter
public struct StructWithIJsonAdapter <: IJsonAdapter<StructWithIJsonAdapter> {
    public var a: Int64 = 0
}

// 如果类实现了其他接口，也不影响 @JsonAdapter 的使用。
@JsonAdapter
public struct StructWithEqutable <: Equatable<StructWithEqutable> {
    public var a: Int64 = 0
    public var b: String = ""

    public init() {}

    public init(a: Int64, b: String) {
        this.a = a
        this.b = b
    }

    public operator func ==(right: StructWithEqutable): Bool {
        return this.a == right.a && this.b == right.b
    }

    public operator func !=(right: StructWithEqutable): Bool {
        return this.a != right.a || this.b != right.b
    }
}




