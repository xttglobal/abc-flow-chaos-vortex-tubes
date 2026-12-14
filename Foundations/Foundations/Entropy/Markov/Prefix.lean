/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.OneSided

/-! Exact finite atoms of the Ionescu–Tulcea trajectory.

The successive-kernel cylinder calculation follows the extension construction
of `OneSided.lean`. -/
noncomputable section
set_option linter.unusedSectionVars false
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset Preorder
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The explicit finite-index equivalence used by the trajectory restriction. -/
def historyIndex (n : ℕ) : Finset.Iic n ≃ Fin (n+1) where
  toFun k := ⟨k.val, by have := Finset.mem_Iic.mp k.property; omega⟩
  invFun k := ⟨k.val, by simp; omega⟩
  left_inv k := by rfl
  right_inv k := by rfl

/-- A word expressed in the finite-history indices of `trajMeasure`. -/
def history {n : ℕ} (w : Fin (n+1) → I) : Finset.Iic n → I :=
  fun k => w (historyIndex n k)

/-- The first `n+1` coordinates form the prescribed word. -/
def prefixSet (n : ℕ) (w : Fin (n+1) → I) : Set (ℕ → I) :=
  {x | ∀ k, x k.val = w k}

theorem measurableSet_prefix (n : ℕ) (w : Fin (n+1) → I) : MeasurableSet (prefixSet n w) :=
by
  simp only [prefixSet, Set.setOf_forall]
  exact MeasurableSet.iInter (fun k => measurableSet_eq_fun (measurable_pi_apply _) measurable_const)

theorem prefix_eq_history (n : ℕ) (w : Fin (n+1) → I) :
    prefixSet n w = (frestrictLe (π := fun _ => I) n) ⁻¹' {history w} := by
  ext x
  change (∀ k, x k.val = w k) ↔ frestrictLe n x = history w
  constructor
  · intro h
    ext k
    exact h (historyIndex n k)
  · intro h k
    exact congrFun h ((historyIndex n).symm k)

variable (R : I → I → ℝ) (hR : ∀ i j, 0 ≤ R i j) (hrow : ∀ i, ∑ j, R i j = 1)

/-- Singleton histories and finite-prefixSet events have the same mass. -/
theorem forward_history_mass (i : I) (n : ℕ) (w : Fin (n+1) → I) :
    (forward R hR hrow i).map (frestrictLe (π := fun _ => I) n) {history w} =
      forward R hR hrow i (prefixSet n w) := by
  rw [Measure.map_apply (measurable_frestrictLe _) (measurableSet_singleton _),
    ← prefix_eq_history]

/-- The initial coordinate is the specified Dirac vertex. -/
theorem forward_initial (i j : I) :
    forward R hR hrow i {x | x 0 = j} = if j = i then 1 else 0 := by
  have h := congrArg (fun μ : Measure (Finset.Iic 0 → I) => μ {fun _ => j})
    (forward_initial_history R hR hrow i)
  rw [Measure.map_apply (measurable_frestrictLe _) (measurableSet_singleton _)] at h
  have he : (frestrictLe (π := fun _ => I) 0) ⁻¹' {fun _ : Finset.Iic 0 => j} = {x : ℕ → I | x 0 = j} := by
    ext x
    change (frestrictLe 0 x = fun _ => j) ↔ x 0 = j
    constructor
    · intro hh
      exact congrFun hh ⟨0, by simp⟩
    · intro hh
      ext k
      have hk : k.val = 0 := by have := Finset.mem_Iic.mp k.property; omega
      simpa [frestrictLe, hk] using hh
  rw [he] at h
  rw [h]
  simp [Measure.dirac_apply', Pi.single_apply, funext_iff, eq_comm]

/-- Appending a vertex multiplies a prefixSet mass by exactly its transition entry. -/
theorem forward_prefix_append (i : I) {n : ℕ} (w : Fin (n+1) → I) (j : I) :
    forward R hR hrow i (prefixSet (n+1) (append w j)) =
      forward R hR hrow i (prefixSet n w) * ENNReal.ofReal (R (w (Fin.last n)) j) := by
  have h := congrArg (fun μ : Measure ((Finset.Iic n → I) × I) => μ ({history w} ×ˢ {j}))
    (Kernel.map_frestrictLe_trajMeasure_compProd_eq_map_trajMeasure
      (μ₀ := Measure.dirac i) (κ := kappa R hR hrow) (X := fun _ => I) (a := n))
  change ((forward R hR hrow i).map (frestrictLe (π := fun _ => I) n) ⊗ₘ kappa R hR hrow n)
    ({history w} ×ˢ {j}) =
    ((forward R hR hrow i).map (fun x => (frestrictLe n x, x (n+1))))
      ({history w} ×ˢ {j}) at h
  rw [Measure.compProd_apply_prod (measurableSet_singleton _) (measurableSet_singleton _),
    lintegral_singleton, kappa_singleton, forward_history_mass,
    Measure.map_apply (by fun_prop) ((measurableSet_singleton _).prod
      (measurableSet_singleton _))] at h
  have he : (fun x : ℕ → I => (frestrictLe n x, x (n+1))) ⁻¹'
      ({history w} ×ˢ {j}) = prefixSet (n+1) (append w j) := by
    ext x
    change (frestrictLe n x = history w ∧ x (n+1) = j) ↔ _
    rw [← show x ∈ prefixSet n w ↔ frestrictLe n x = history w from
      Set.ext_iff.mp (prefix_eq_history n w) x]
    constructor
    · rintro ⟨hw, hj⟩ k
      refine Fin.lastCases ?_ (fun k => ?_) k
      · simpa using hj
      · simpa using hw k
    · intro hw
      exact ⟨fun k => by simpa using hw k.castSucc,
        by simpa using hw (Fin.last (n+1))⟩
  rw [he] at h
  exact h.symm.trans (mul_comm _ _)

/-- Every finite prefixSet has the raw Dirac-start product weight. -/
theorem forward_prefix (i : I) (n : ℕ) (w : Fin (n+1) → I) :
    forward R hR hrow i (prefixSet n w) =
      (if w 0 = i then 1 else 0) *
        ∏ k : Fin n, ENNReal.ofReal (R (w k.castSucc) (w k.succ)) := by
  induction n with
  | zero =>
    have he : prefixSet 0 w = {x : ℕ → I | x 0 = w 0} := by
      ext x
      simp [prefixSet, Fin.forall_fin_one]
    simp [he, forward_initial]
  | succ n ih =>
    obtain ⟨⟨j, v⟩, hw⟩ := (Fin.snocEquiv (fun _ : Fin (n+2) => I)).surjective w
    rw [← hw]
    change forward R hR hrow i (prefixSet (n+1) (append v j)) =
      (if append v j 0 = i then 1 else 0) * ∏ k : Fin (n+1),
        ENNReal.ofReal (R (append v j k.castSucc) (append v j k.succ))
    rw [forward_prefix_append, ih, Fin.prod_univ_castSucc]
    have hz : append v j 0 = v 0 := append_castSucc v j 0
    change _ = (if append v j 0 = i then 1 else 0) * _
    simp only [← Fin.castSucc_succ, append_castSucc,
      Fin.succ_last, append_last, hz]
    rw [mul_assoc]

end Foundations.Entropy.Markov
