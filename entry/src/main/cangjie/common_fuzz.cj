package ohos_app_cangjie_entry

import std.core.*
import std.random.*
import std.collection.*
import std.math.*
import std.fs.*
import std.time.*

var ascii_chars:Array<String>=getAsciiChar().toArray()
var chineses:Array<String>=getChineses().toArray()
var janpaneses:Array<String>=getJanpaneses().toArray()
var koreans:Array<String>=getKorean().toArray()
var symbols:Array<String>=getSymbols().toArray()
//仓颉可表达的所有unicode字符
var unicode_chars:Array<String>=getUnicodeChars().toArray()

let m: Random = Random()//全局通用

//拉丁语系:ASCII:包含空格、数字、大小写字母和常见标点符号。
func getAsciiChar():ArrayList<String>{
    var ascii_letters:ArrayList<String>=ArrayList<String>()
    //U+0020 ~ U+007F
    for(item in 32..128){
        ascii_letters.add(Rune(UInt32(item)).toString())
    }
    return ascii_letters
}
//中文基本汉字：U+4E00 ~ U+9FFF
//中文扩展 A：U+3400 ~ U+4DBF
func getChineses():ArrayList<String>{
    var chineses:ArrayList<String>=ArrayList<String>()
    //U+4E00 ~ U+9FFF
    for(item in 19968..40960){
        chineses.add(Rune(UInt32(item)).toString())
    }
    for(item in 13312..19904){
        chineses.add(Rune(UInt32(item)).toString())
    }
    return chineses
}
//日文平假名：U+3040 ~ U+309F
//日文片假名：U+30A0 ~ U+30FF
func getJanpaneses():ArrayList<String>{
    var janpaneses:ArrayList<String>=ArrayList<String>()
    for(item in 12352..12447){
        janpaneses.add(Rune(UInt32(item)).toString())
    }
    for(item in 12448..12544){
        janpaneses.add(Rune(UInt32(item)).toString())
    }
    return janpaneses
}

//韩文 Hangul：U+AC00 ~ U+D7AF
func getKorean():ArrayList<String>{
    var korean:ArrayList<String>=ArrayList<String>()
    //U+4E00 ~ U+9FFF
    for(item in 12448..12544){
        korean.add(Rune(UInt32(item)).toString())
    }
    return korean
}
//表情符号（Emoji）:U+1F600 ~ U+1F64F,U+1F300 ~ U+1F5FF
//数学符号：U+2200 ~ U+22FF
//货币符号：U+20A0 ~ U+20CF
//箭头符号：U+2190 ~ U+21FF
//Latin-1:包含一些西欧语言的特殊字符，如 é、ñ、ç 等。
func getSymbols():ArrayList<String>{
    var symbols:ArrayList<String>=ArrayList<String>()
    for(item in 128512..128592){
        symbols.add(Rune(UInt32(item)).toString())
    }
    for(item in 127744..128511){
        symbols.add(Rune(UInt32(item)).toString())
    }
    //数学符号：U+2200 ~ U+22FF
    for(item in 8704..8959){
        symbols.add(Rune(UInt32(item)).toString())
    }
    //货币符号：U+20A0 ~ U+20CF
    for(item in 8352..8399){
        symbols.add(Rune(UInt32(item)).toString())
    }
    //箭头符号：U+2190 ~ U+21FF
    for(item in 8592..8703){
        symbols.add(Rune(UInt32(item)).toString())
    }
    //Latin-1:包含一些西欧语言的特殊字符，如 é、ñ、ç 等。U+0080 ~ U+00FF
    for(item in 128..256){
        symbols.add(Rune(UInt32(item)).toString())
    }
    return symbols
}
//unicode_chars：cangjie允许的范围：[0x0000, 0xD7FF] 或 [0xE000, 0x10FFFF]
func getUnicodeChars():Array<String>{
    var unicodeChar:ArrayList<String>=ArrayList<String>()
    for(item in 0x0000..0xD7FF){
        unicodeChar.add(Rune(UInt32(item)).toString())
    }
    for(item in 0xE000..0x10FFFF){
        unicodeChar.add(Rune(UInt32(item)).toString())
    }
    return unicodeChar.toArray()
}

func randomString(max_length!:UInt64=100):String{
    var len=m.nextUInt64(max_length)+10
    var target=""
    while(target.size<Int64(len)){
        target+=ascii_chars[abs(m.nextInt64(ascii_chars.size))]
        target+=chineses[abs(m.nextInt64(chineses.size))]
        target+=janpaneses[abs(m.nextInt64(janpaneses.size))]
        target+=koreans[abs(m.nextInt64(koreans.size))]
        target+=symbols[abs(m.nextInt64(symbols.size))]
    }
    return target
}
// 生成超长字符串
func longString(max_length!:UInt64=10000): String {
    var len=m.nextUInt64(max_length)+10
    var target=""
    if(len>100){
        while(target.size<Int64(len)){
            target+=unicode_chars[abs(m.nextInt64(unicode_chars.size))]
        }
    }
    return target
}

// 生成 Unicode 字符字符串
func getUnicodeStrings(max_length!: UInt64 = 10): String {
    var len=m.nextUInt64(max_length)+10
    var target = ''
    while(target.size<Int64(len)){
        target+= unicode_chars[abs(m.nextInt64(unicode_chars.size))]
    }
    return target
}

/**
 * 生成多种类型随机字符串
 * @param count 循环5种类型字符串拼接几次
 * @returns 返回随机字符串数组
 */
func getFuzzString(): String {
    var initString :String= ""
    let count=m.nextUInt64(20000)//随机生成字符串长度
    while(initString.size<Int64(count)){
        initString+=randomString()
        initString+=getUnicodeStrings()
        initString+=longString()
    }
    var unique_cases=HashSet<String>(initString)
    return String.join(unique_cases.toArray(), delimiter: "") // 拼回连续字符串
}