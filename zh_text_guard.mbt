///|
/// zh_text_guard: 中文电商文案质检库
/// 检测绝对化用语、承诺型表述，给出分级报告。

///|
#derive(Debug, Eq)
pub struct Finding {
  word : String
  category : String
  level : Int32 // 1=提示 2=警告 3=高风险
}

///|
fn chars_of(s : String) -> Array[Char] {
  let a : Array[Char] = []
  for c in s {
    a.push(c)
  }
  a
}

///|
pub fn contains_word(text : String, word : String) -> Bool {
  let t = chars_of(text)
  let w = chars_of(word)
  if w.length() == 0 || w.length() > t.length() {
    return false
  }
  for i in 0..<=(t.length() - w.length()) {
    let mut ok = true
    for j in 0..<w.length() {
      if t[i + j] != w[j] {
        ok = false
        break
      }
    }
    if ok {
      return true
    }
  }
  false
}

///|
pub fn absolute_words() -> Array[String] {
  [
    "最好", "第一", "顶级", "极致", "完美", "国家级", "世界级", "首选",
    "唯一", "最优",
  ]
}

///|
pub fn promise_words() -> Array[String] {
  [
    "保证", "包过", "稳赚", "百分百", "100%", "无效退款", "必过",
    "包赚钱",
  ]
}

///|
pub fn check_text(text : String) -> Array[Finding] {
  let out : Array[Finding] = []
  for w in absolute_words() {
    if contains_word(text, w) {
      out.push({ word: w, category: "绝对化用语", level: 3, })
    }
  }
  for w in promise_words() {
    if contains_word(text, w) {
      out.push({ word: w, category: "承诺型表述", level: 2, })
    }
  }
  out
}

///|
pub fn score(text : String) -> Int32 {
  let mut s = 100
  for f in check_text(text) {
    s = s - f.level * 10
  }
  if s < 0 {
    0
  } else {
    s
  }
}

///|
pub fn report(text : String) -> String {
  let findings = check_text(text)
  if findings.length() == 0 {
    return "质检通过，评分100"
  }
  let mut r = "评分" + score(text).to_string() + "，发现问题："
  for f in findings {
    r = r + " [" + f.category + ":" + f.word + "]"
  }
  r
}
