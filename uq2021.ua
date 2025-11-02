┌─╴Quest₁
  # 2021-1: Are You a Bacteria?
  # https://apl.quest/2021/1/
  F ← ×100˜÷/+⟜⧻∊"GC"

  ⍤⤙= 100 F "GCGCGCGCCCGGGGCCG"
  ⍤⤙= 50 F "ACGTACGTACGTACGT"
  ⍤⤙= 58.33 ⁅₂ F ▽ [10 12 16 10] "ACGT"
└─╴

┌─╴Quest₂
  # 2021-2: Index-Of Modified
  # https://apl.quest/2021/2/
  F ← ×⟜≠∩(+1)⊃⨂⧻

  ⍤⤙≍ [3 0 4] F "DYALOG" "APL"
  Abc ← "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
  ⍤⤙≍ [5 2 0] F (↯5_5 Abc) "UVWXY"_"FGHIJ"_"XYZZY"

  # `+1⨂` is the analog to index-of in APL
└─╴

┌─╴Quest₃
  # 2021-3: Multiplicity
  # https://apl.quest/2021/3/
  F ← ▽⊸≡◇(¬≍[])⍚(▽⊸≠0)≡□⊞(×=0⊸◿)
  # ↑ I bet there is a simpler solution

  Y ← [5 7 8 1 12 10 20 16 11 4 2 15 3 18 14 19 13 9 17 6]

  ⍤⤙≍ (
    F [2 4 7 3 9] Y
    {[8 12 10 20 16 4 2 18 14 6] [8 12 20 16 4] [7 14] [12 15 3 18 9 6] [18 9]}
  )

  ⍤⤙≍ (
    F 3 ⇡₁10
    {[3] [6] [9]}
  )

  ⍤⤙≍(
    F 6_7 42
    {[42] [42]}
  )

  # doesn’t work, result is [□], should be [□|□|□]
  # F 2_3_5 []

  # not sure if equivalent to ⍬
  ⍤⤙≍(
    F [] ⇡₁10
    {}
  )
└─╴

┌─╴Quest₄
  # 2021-4: Square Peg, Round Hole
  # https://apl.quest/2021/4/
  F ← -⊃(÷2ⁿ2)(×πⁿ2÷2)

  ⍤⤙≍ (
    F ×2⇡₁ 5
    [1.1415926535897931 4.5663706143591725 10.274333882308138 18.26548245743669 28.53981633974483]
  )

  ⍤⤙≍ (
    F ×√ 2 ↯ 3_3 ⇡₁ 9
    [[0.5707963267948968 2.283185307179587 5.137166941154071]
     [9.132741228718348 14.26990816987242 20.548667764616283]
     [27.969020012949926 36.530964914873394 46.23450247038663]]
  )
└─╴

┌─╴Quest₅
  # 2021-5: Rect-ify
  # https://apl.quest/2021/5/
  # My initial approach:
  # F ← °□⊣↙⌈÷2⊸⧻▽⊓♭(♭≡₁□)⤚≡₁(=/×)⊸(˙⊞⊟ ▽=0⤚◿)⊸⇡₁
  # Demonstrated solution, adapted to Uiua:
  F ← ↙2↘/+⟜(⊂0▽2+1⊚)=0◿⊸⇡₁

  ⍤⤙≍ [3 4] F 12
  ⍤⤙≍ [4 4] F 16
  ⍤⤙≍ [1 7] F 7
  ⍤⤙≍(
    ≡F⇡₁ 19
    [[1 1] [1 2] [1 3] [2 2] [1 5] [2 3] [1 7] [2 4] [3 3] [2 5] [1 11] [3 4] [1 13] [2 7] [3 5] [4 4] [1 17] [3 6] [1 19]]
  )
  ⍤⤙≍ [[999 1001] [1000 1000]] ≡F[999999 1000000]

  # `⊚` (where) gets the indices from a boolean mask
└─╴

┌─╴Quest₆
  # 2021-6: Fischer Random Chess
  # https://apl.quest/2021/6/
  F ← ×⊃(≍"RKR"▽⊸∊"KR")(/≠◿2⊚=@B)
  # Alternative with pattern matching:
  F′ ← ×⊃(=1/◇↧⍚/↥="R"°/$"_K_")(/≠◿2⊚=@B)

  ⍤⤙=1 F "RNBQKBNR"
  ⍤⤙=1 F "BBNRKNRQ"
  ⍤⤙=0 F "RBBNQNRK"
  ⍤⤙=0 F "BRBKRNQN"

  # `∊` (memberof) boolean-matches multiple elements
└─╴

┌─╴Quest₇
  # 2021-7: Can You Feel the Magic?
  # https://apl.quest/2021/7/
  F ← ≍⊸↻1⊂₄⊃(∩(/+⌝⤸0_0)⟜⇌|≡/+|/+)

  ⍤⤙=1 F ↯[1 1] 42
  ⍤⤙=1 F ↯[3 3] [4 9 2 3 5 7 8 1 6]
  ⍤⤙=0 F ↯[2 2] [1 2 3 4]

  # `≍⊸↻1` is an idiom to check equality of all rows
  # `⌝⤸0_0` gets diagonals in a matrix
└─╴

┌─╴Quest₈
  # 2021-8: Time to Make a Difference
  # https://apl.quest/2021/8/
  F ← ⌵-∩(⌝⊥[60 24 ∞] ⇌)

  ⍤⤙=165 F [2 30] [5 15]
  ⍤⤙=165 F [5 15] [2 30]
  ⍤⤙=1440 F [1 0 0] 0
  ⍤⤙=1440 F [1 0 0] []
  ⍤⤙=120 F [1 0] [¯1 0]
  ⍤⤙=0 F [1.5 0] 90

  # `⌝⊥` works by default with scalars and empty lists
  # which can be shorter than the base list
  # if the input_n > base_n, it’ll just add the rest
  # so no preprocessing necessary like in APL
└─╴

┌─╴Quest₉
  # 2021-9: In the Long Run
  # https://apl.quest/2021/9/
  F ← /↥⊜⧻⊂0+2±⊸⧈₂/-
  # alternative, adapted from demonstrated solution:
  F′ ← /↥⧈₂/-⊚⍜⇌(⊂1)⊂1⧈₂/≠±⧈₂/-

  ⍤⤙=3 F [1 2 3 5 5 5 6 4 3]
  ⍤⤙=4 F [1 2 3 4 4 4 4 4 5 4 3]
  ⍤⤙=1 F [1 2]

  # `⧈₂/(±-)` gets the directions as integers:
  #   incr. → 1 | same → 0 | decr. → ¯1
  # `⊜⧻` counts consecutive equal directions
  #   but keys i≤0 get ignored in `⊜`, so we add 2
  #   and append 0 to make both lists equal length
└─╴

┌─╴Quest₁₀
  # 2021-10: On the Right Side
  # https://apl.quest/2021/10/
  F ← ≡°□⍚⬚@ ↙¯

  ⍤⤙≍(
    F 6 {"⍒"}
    ["     ⍒"]
  )
  ⍤⤙≍(
    F 8 {@K @E "Iverson"}
    ["       K"
     "       E"
     " Iverson"]
  )
  ⍤⤙≍(
    F 10 {"Parade"}
    ["    Parade"]
  )
  ⍤⤙≍(
    F 8 {"Longer Phrase" "APL" "Parade"}
    ["r Phrase"
     "     APL"
     "  Parade"]
  )

  # similar to APL, `↙` (take) with n>length and a
  # given fill item pads the array with the fill item
  # from either side (n being positive or negative)
└─╴
