/-
  「〜がち」の多用に関する構文・意味論・文脈適切性の形式化
  Lean 4 本体のみでビルドできる自己完結版

  このファイルは、言語現象の「構造」と「論理的含意」を
  形式的に記述することを目的としています。
  外部ライブラリ（Mathlib など）は不要です。
-/

-- ============================================================
-- 1. 統語構造（形態素レベルの分類）
-- ============================================================

/-- 「〜がち」の前に来る語のカテゴリ -/
inductive GachiPrefix where
  | noun        -- 名詞（病気がち、忘れ物がち）
  | verbStem    -- 動詞の連用形（曇りがち、疲れがち）
  | adjectival  -- 形容詞的・副詞的な用法（マジがち、ガチがち）
  deriving Repr, BEq

-- ============================================================
-- 2. 意味論的分類
-- ============================================================

/-- 「〜がち」の意味論的カテゴリ
    従来の用法から現代の拡張用法までを型として区別する -/
inductive GachiMeaning where
  | objectiveTendency   -- 客観的な頻度・傾向（「病気がち」「曇りがち」）
  | subjectiveEmphasis  -- 主観的な強調（「がちで美味しい」「がちで疲れた」）
  | selfLabeling        -- 自己・他者ラベル化（「引きこもりがちな性格」）
  | hedging             -- 主張の弱め・曖昧化
  deriving Repr, BEq

namespace GachiMeaning

/-- 用法の「厳密さ」を判定する述語
    客観的傾向のみが、頻度という測定可能な基準を持つ -/
def isPrecise : GachiMeaning → Prop
  | .objectiveTendency => True
  | _                  => False

end GachiMeaning

-- ============================================================
-- 3. 文脈（使用場面）の定義
-- ============================================================

/-- 言語使用の文脈（場面） -/
inductive UsageContext where
  | formalWriting       -- 論文、公文書、ニュース記事
  | casualConversation  -- 日常の対面会話
  | sns                 -- SNS（X、Instagram、TikTok 等）
  | workplace           -- 職場・ビジネスメール
  deriving Repr, BEq

-- ============================================================
-- 4. 「〜がち」構文全体の構造
-- ============================================================

/-- 「〜がち」構文を一つの構造体として定義
    コーパス分析では、各用例をこの型の値として符号化する -/
structure GachiExpression where
  prefixType : GachiPrefix  -- 前に来る語のカテゴリ
  baseWord : String         -- 接尾辞に先行する語（"病気"、"マジ" など）
  meaning  : GachiMeaning   -- 分析者が割り当てた意味カテゴリ
  deriving Repr

-- ============================================================
-- 5. 文脈適切性の定義
-- ============================================================

/-- ある「〜がち」の用法が、ある文脈で適切かどうかを定義する関係

    「適切」は社会的・文化的な合意に依存するため、
    ここでは公理ではなく定義として与える。
    導出される定理は「この規範のもとでの論理的帰結」である。 -/
def appropriate : GachiMeaning → UsageContext → Prop
  -- 客観的傾向は、頻度を測定できるため、どの文脈でも適切
  | .objectiveTendency, _ =>
      True

  -- 主観的強調は、カジュアルな文脈でのみ適切
  | .subjectiveEmphasis, .sns =>
      True
  | .subjectiveEmphasis, .casualConversation =>
      True
  | .subjectiveEmphasis, .formalWriting =>
      False
  | .subjectiveEmphasis, .workplace =>
      False

  -- 自己ラベル化も、カジュアルな文脈でのみ適切
  | .selfLabeling, .sns =>
      True
  | .selfLabeling, .casualConversation =>
      True
  | .selfLabeling, .formalWriting =>
      False
  | .selfLabeling, .workplace =>
      False

  -- ヘッジングは、正式な文脈では不適切（情報を回避しているため）
  | .hedging, .formalWriting =>
      False

  -- その他の組み合わせは仮に適切とする（実証研究で修正可能）
  | _, _ =>
      True

-- ============================================================
-- 6. 定理：文脈適切性に関する論理的帰結
-- ============================================================

/-- 定理 1：主観的強調の「がち」は、正式な文章では不適切である -/
theorem subjectiveEmphasis_notAppropriate_formal :
    ¬ appropriate .subjectiveEmphasis .formalWriting := by
  simp [appropriate]

/-- 定理 2：客観的傾向の「がち」は、どの文脈でも常に適切である -/
theorem objectiveTendency_alwaysAppropriate (ctx : UsageContext) :
    appropriate .objectiveTendency ctx := by
  simp [appropriate]

/-- 定理 3：職場文脈では、主観的強調と自己ラベル化の両方が不適切である -/
theorem workplace_restricts_meaning (m : GachiMeaning)
    (h : m = .subjectiveEmphasis ∨ m = .selfLabeling) :
    ¬ appropriate m .workplace := by
  cases h with
  | inl h =>
    rw [h]
    simp [appropriate]
  | inr h =>
    rw [h]
    simp [appropriate]

/-- 定理 4：厳密な用法は、客観的傾向に限られる -/
theorem precise_implies_objective (m : GachiMeaning) :
    m.isPrecise → m = .objectiveTendency := by
  cases m <;> simp [GachiMeaning.isPrecise]

-- ============================================================
-- 7. 用法変化の構造：厳密性の順序
-- ============================================================

/-- 用法ごとの厳密性のランク
    objectiveTendency > selfLabeling > hedging > subjectiveEmphasis -/
abbrev strictnessRank : GachiMeaning → Nat
  | .objectiveTendency  => 3
  | .selfLabeling       => 2
  | .hedging            => 1
  | .subjectiveEmphasis => 0

/-- 「a は b より厳密である」という順序 -/
abbrev strictnessOrder (a b : GachiMeaning) : Prop :=
  strictnessRank b < strictnessRank a

/-- 定理 5：厳密性順序は非反射的である -/
theorem strictnessOrder_irreflexive (m : GachiMeaning) :
    ¬ strictnessOrder m m := by
  unfold strictnessOrder
  exact Nat.lt_irrefl _

/-- 客観的傾向は主観的強調より厳密である -/
theorem objective_stricter_than_subjective :
    strictnessOrder .objectiveTendency .subjectiveEmphasis := by
  decide

-- ============================================================
-- 8. 記述的統計と規範的評価の分離
-- ============================================================

/-- 世論調査などから得られる「記述的事実」 -/
inductive DescriptiveFact where
  | widelyUsed (m : GachiMeaning) (ctx : UsageContext)
  | recognized (m : GachiMeaning) (ctx : UsageContext)

/-- 規範的な「使うべき／避けるべき」という主張 -/
inductive NormativeClaim where
  | shouldUse (m : GachiMeaning) (ctx : UsageContext)
  | shouldAvoid (m : GachiMeaning) (ctx : UsageContext)

/-- 記述と規範を別々のフィールドに持つ分析結果
    両者を混同しないことを、型のレベルで強制する -/
structure AnalysisClaim where
  descriptive : DescriptiveFact
  normative   : Option NormativeClaim

-- ============================================================
-- 9. 世論調査（言語態度調査）との接続
-- ============================================================

/-- 言語態度調査の構造
    実際のデータは CSV 等で管理し、Lean ではその「性質」を記述する -/
structure LanguageAttitudeSurvey where
  respondentCount : Nat
  ageGroup : Fin respondentCount → String
  acceptanceRate : Fin respondentCount → Float  -- 0.0 〜 1.0
  preferredContext : Fin respondentCount → UsageContext
  meaningRecognized : Fin respondentCount → GachiMeaning → Bool

-- ============================================================
-- 10. 動作確認用の例
-- ============================================================

def exampleExpression : GachiExpression :=
  { prefixType := .noun, baseWord := "病気", meaning := .objectiveTendency }

#eval exampleExpression
#eval strictnessRank .objectiveTendency

/-
  【使用法】
  1. コーパス（SNS 投稿、新聞記事など）から「〜がち」の用例を抽出する
  2. 各用例を `GachiExpression` として符号化する（prefixType, baseWord, meaning）
  3. `appropriate` を使って、各用例がその文脈で適切かを判定する
  4. 世論調査データと組み合わせて、「認識」と「適切性」の乖離を分析する
  5. 統計分析の正当性（不偏性、一致性など）は Lean の別ライブラリで証明する
-/
