import Mathlib.Analysis.SpecialFunctions.OrdinaryHypergeometric
import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-- The real Gauss hypergeometric function in (1.2). -/
noncomputable def QiuMaXiangGaussZeroBalanced.gauss (a b c x : ℝ) : ℝ :=
  ordinaryHypergeometric (𝔸 := ℝ) a b c x

/-- The shifted quotient differentiated in (1.6). -/
noncomputable def QiuMaXiangGaussZeroBalanced.quot (a b x : ℝ) : ℝ :=
  QiuMaXiangGaussZeroBalanced.gauss (a + 1) (b + 1) (a + b + 1) x /
    QiuMaXiangGaussZeroBalanced.gauss a b (a + b) x

/-- The strict comparison appearing in (1.7). -/
def QiuMaXiangGaussZeroBalanced.ineq17 (a r : ℝ) : Prop :=
  QiuMaXiangGaussZeroBalanced.gauss (a + 1) (2 - a) 2 r /
      QiuMaXiangGaussZeroBalanced.gauss a (1 - a) 1 r >
    QiuMaXiangGaussZeroBalanced.gauss (a + 1) (5 / 2 - a) (5 / 2) r /
      QiuMaXiangGaussZeroBalanced.gauss a (3 / 2 - a) (3 / 2) r

/-- Both classifications of Conjecture 6.2. -/
def wishpool_target_prop : Prop :=
  (∀ a b : ℝ, 0 < a → 0 < b →
    ((∀ x ∈ Set.Ioo (0 : ℝ) 1, deriv (fun β => QiuMaXiangGaussZeroBalanced.quot a β x) b < 0) ↔
      b ≤ Real.sqrt (a * (a + 1)))) ∧
  (∀ a : ℝ, 0 < a → a < 1 →
    ((∀ r ∈ Set.Ioo (0 : ℝ) 1, QiuMaXiangGaussZeroBalanced.ineq17 a r) ↔ 3 / 7 ≤ a))
