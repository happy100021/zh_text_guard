///|
test "contains" {
  assert_true(@zh_text_guard.contains_word("全网最好用的PPT", "最好"))
  assert_true(!@zh_text_guard.contains_word("专业PPT美化", "最好"))
}

///|
test "check" {
  let f = @zh_text_guard.check_text("最好保证包过")
  assert_eq(f.length(), 3)
  assert_eq(@zh_text_guard.check_text("专业一对一服务").length(), 0)
}

///|
test "score" {
  assert_eq(@zh_text_guard.score("专业服务"), 100)
  assert_true(@zh_text_guard.score("最好") < 100)
}
