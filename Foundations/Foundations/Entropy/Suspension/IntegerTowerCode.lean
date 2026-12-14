/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Suspension.IntegerTower
import Foundations.Entropy.Metric.Names
import Foundations.Entropy.Metric.ConditionalSentinel

/-! Marked tower symbols and the exact geometry of past base visits.
The symbol must encode the roof when it is used to decode return status. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.IntegerRoofTower
variable {X J : Type*} [MeasurableSpace X]

/-- Emit a base symbol only at level zero; other levels emit the sentinel. -/
def code (r : X → ℕ) (γ : X → J) (z : Space r) : Option J :=
  if z.val.2 = 0 then some (γ z.val.1) else none

omit [MeasurableSpace X] in
@[simp] theorem code_base (r : X → ℕ) (hpos : ∀ x, 0 < r x) (γ : X → J) (x : X) :
    code r γ (base r hpos x) = some (γ x) := by simp [code,base]

omit [MeasurableSpace X] in
@[simp] theorem code_eq_none (r : X → ℕ) (γ : X → J) (z : Space r) :
    code r γ z = none ↔ z.val.2 ≠ 0 := by
  simp only [code]
  split_ifs <;> simp_all

theorem measurable_code [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
    [MeasurableSpace (Option J)] [DiscreteMeasurableSpace (Option J)]
    (r : X → ℕ) (γ : X → J) (hγ : Measurable γ) : Measurable (code r γ) := by
  have hx : Measurable (fun z : Space r => z.val.1) := measurable_fst.comp measurable_subtype_coe
  have hj : Measurable (fun z : Space r => z.val.2) := measurable_snd.comp measurable_subtype_coe
  exact Measurable.ite (measurableSet_eq_fun hj measurable_const)
    ((measurable_of_finite some).comp (hγ.comp hx)) measurable_const

/-- While the past stays in one column, the level is exactly decremented. -/
theorem prev_iterate_level (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (x : X) (j : ℕ) (hj : j < r x) (k : ℕ) (hk : k ≤ j) :
    (prev R r hpos)^[k] ⟨(x,j),hj⟩ = ⟨(x,j-k),by change j-k < r x; omega⟩ := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [Function.iterate_succ_apply',ih (by omega)]
    have hn : j-k ≠ 0 := by omega
    apply Subtype.ext
    simp only [prev,dif_neg hn]
    congr 1

/-- Starting at the base, the prior column is that of the actual inverse base map. -/
theorem prev_iterate_base (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (x : X) (d : ℕ) (hd0 : 0 < d) (hd : d ≤ r (R.symm x)) :
    (prev R r hpos)^[d] (base r hpos x) =
      ⟨(R.symm x,r (R.symm x)-d),by change r (R.symm x)-d < r (R.symm x); have := hpos (R.symm x); omega⟩ := by
  have he : d = (d-1)+1 := by omega
  conv_lhs => rw [he,Function.iterate_succ_apply]
  have hp : r (R.symm x)-1 < r (R.symm x) := by have := hpos (R.symm x); omega
  have hprev : prev R r hpos (base r hpos x) = ⟨(R.symm x,r (R.symm x)-1),hp⟩ := by
    simp [prev,base]
  rw [hprev,prev_iterate_level R r hpos (R.symm x) (r (R.symm x)-1) hp (d-1) (by omega)]
  apply Subtype.ext
  change (R.symm x,r (R.symm x)-1-(d-1)) = (R.symm x,r (R.symm x)-d)
  congr 1; omega

/-- The preceding base symbol occurs at precisely the previous column's height. -/
theorem prev_base_return (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (x : X) :
    (prev R r hpos)^[r (R.symm x)] (base r hpos x) = base r hpos (R.symm x) := by
  rw [prev_iterate_base R r hpos x _ (hpos _) le_rfl]
  apply Subtype.ext
  simp [base]

/-- The most recent strictly past base symbol: its elapsed time, base point,
absence of closer emissions, and the test distinguishing a current return. -/
theorem most_recent_past_base (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (z : Space r) :
    ∃ d : ℕ, 0 < d ∧ d ≤ K ∧ ∃ x : X,
      code r γ ((prev R r hpos)^[d] z) = some (γ x) ∧
      (∀ e : ℕ, 0 < e → e < d → code r γ ((prev R r hpos)^[e] z) = none) ∧
      (z.val.2 = 0 ↔ d = r x) := by
  rcases z with ⟨⟨x,j⟩,hj⟩
  change j < r x at hj
  by_cases hz : j = 0
  · subst j
    refine ⟨r (R.symm x),hpos _,hK _,R.symm x,?_,?_,by simp⟩
    · change code r γ ((prev R r hpos)^[r (R.symm x)] (base r hpos x)) = _
      rw [prev_base_return,code_base]
    · intro e he0 he
      change code r γ ((prev R r hpos)^[e] (base r hpos x)) = none
      rw [prev_iterate_base R r hpos x e he0 he.le,code_eq_none]
      change r (R.symm x)-e ≠ 0
      omega
  · refine ⟨j,Nat.pos_of_ne_zero hz,lt_of_lt_of_le hj (hK x) |>.le,x,?_,?_,?_⟩
    · rw [prev_iterate_level R r hpos x j hj j le_rfl]
      simp [code]
    · intro e he0 he
      rw [prev_iterate_level R r hpos x j hj e he.le,code_eq_none]
      change j-e ≠ 0
      omega
    · change j = 0 ↔ j = r x
      exact iff_of_false hz (Nat.ne_of_lt hj)

/-- If equal past windows cover at least K steps, then their nearest emissions
have the same elapsed time and roof. Hence the present return status agrees. -/
theorem same_past_base_status (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (ρ : J → ℕ)
    (hroof : ∀ x, ρ (γ x) = r x) (z w : Space r)
    (he : ∀ d : ℕ, 0 < d → d ≤ K →
      code r γ ((prev R r hpos)^[d] z) = code r γ ((prev R r hpos)^[d] w)) :
    z.val.2 = 0 ↔ w.val.2 = 0 := by
  obtain ⟨d,hd0,hdK,x,hx,hbefore,hs⟩ := most_recent_past_base R r hpos K hK γ z
  obtain ⟨e,he0,heK,y,hy,hbefore',hs'⟩ := most_recent_past_base R r hpos K hK γ w
  have hde : d = e := by
    rcases lt_trichotomy d e with h | h | h
    · have hh := (hx.symm.trans (he d hd0 hdK)).trans (hbefore' d hd0 h)
      cases hh
    · exact h
    · have hh := ((hbefore e he0 h).symm.trans (he e he0 heK)).trans hy
      cases hh
  have hxy : γ x = γ y := by
    have hh := hx.symm.trans ((he d hd0 hdK).trans (hde ▸ hy))
    exact Option.some.inj hh
  have hrxy : r x = r y := by rw [← hroof x,← hroof y,hxy]
  rw [hs,hs',hde,hrxy]

/-- The literal past word excludes the present and includes time -L. -/
def pastName (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (γ : X → J) (L : ℕ) : Space r → (Fin L → Option J) :=
  Metric.name (prev R r hpos) (code r γ) L ∘ prev R r hpos

theorem pastName_apply (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (γ : X → J) (L : ℕ) (z : Space r) (i : Fin L) :
    pastName R r hpos γ L z i = code r γ ((prev R r hpos)^[i.val+1] z) := by
  simp only [pastName,Function.comp_apply,Metric.name,Function.iterate_succ_apply]

theorem pastName_eq_base_status (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (ρ : J → ℕ)
    (hroof : ∀ x, ρ (γ x) = r x) (L : ℕ) (hL : K ≤ L) (z w : Space r)
    (he : pastName R r hpos γ L z = pastName R r hpos γ L w) :
    z.val.2 = 0 ↔ w.val.2 = 0 := by
  apply same_past_base_status R r hpos K hK γ ρ hroof z w
  intro d hd0 hdK
  have hi : d-1 < L := by omega
  have hh := congrFun he ⟨d-1,hi⟩
  simpa only [pastName_apply,show d-1+1 = d by omega] using hh

/-- A finite Boolean function of the actual past word decides whether the
present code is the sentinel. Impossible words may receive either default. -/
theorem exists_past_status_decoder (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (ρ : J → ℕ)
    (hroof : ∀ x, ρ (γ x) = r x) (L : ℕ) (hL : K ≤ L) :
    ∃ d : (Fin L → Option J) → Bool, ∀ z : Space r,
      code r γ z = none ↔ d (pastName R r hpos γ L z) = false := by
  classical
  let d : (Fin L → Option J) → Bool := fun v =>
    decide (∃ z : Space r, pastName R r hpos γ L z = v ∧ z.val.2 = 0)
  refine ⟨d,?_⟩
  intro z
  have he : (∃ w : Space r, pastName R r hpos γ L w = pastName R r hpos γ L z ∧
      w.val.2 = 0) ↔ z.val.2 = 0 := by
    constructor
    · rintro ⟨w,hw,hw0⟩
      exact (pastName_eq_base_status R r hpos K hK γ ρ hroof L hL w z hw).mp hw0
    · intro hz
      exact ⟨z,rfl,hz⟩
  simp only [code_eq_none,d,decide_eq_false_iff_not,he]

variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
    [MeasurableSpace (Option J)] [DiscreteMeasurableSpace (Option J)]

theorem measurable_pastName (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (γ : X → J) (hγ : Measurable γ) (L : ℕ) :
    Measurable (pastName R r hpos γ L) :=
  (Metric.measurable_name _ (measurable_prev R r hr hpos) _ (measurable_code r γ hγ) L).comp
    (measurable_prev R r hr hpos)

/-- The actual normalized tower conditional entropy is exactly the base
conditional entropy scaled by the reciprocal actual mean roof. The decoder
and level-zero restriction are proved, not supplied as entropy premises. -/
theorem conditional_code_past (μ : Measure X) [IsProbabilityMeasure μ] (R : X ≃ᵐ X)
    (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x)
    (K : ℕ) (hK : ∀ x, r x ≤ K) (γ : X → J) (hγ : Measurable γ)
    (ρ : J → ℕ) (hroof : ∀ x, ρ (γ x) = r x) (L : ℕ) (hL : K ≤ L) :
    letI := probability_isProbability μ r hr hpos K hK
    Metric.conditionalPartitionEntropy (probability μ r) (code r γ) (pastName R r hpos γ L)
      (measurable_code r γ hγ) (measurable_pastName R r hr hpos γ hγ L) =
      (1 / (∫ x, (r x : ℝ) ∂μ)) *
        Metric.conditionalPartitionEntropy μ γ (pastName R r hpos γ L ∘ base r hpos)
          hγ ((measurable_pastName R r hr hpos γ hγ L).comp (measurable_base r hpos)) := by
  letI := probability_isProbability μ r hr hpos K hK
  obtain ⟨d,hd⟩ := exists_past_status_decoder R r hpos K hK γ ρ hroof L hL
  have hM : 0 < ∫ x, (r x : ℝ) ∂μ := lt_of_lt_of_le zero_lt_one (roof_mean_bounds μ r hr hpos K hK).1
  have he : {z : Space r | code r γ z ≠ none} = {z | z.val.2 = 0} := by
    ext z
    exact (not_congr (code_eq_none r γ z)).trans not_not
  apply Metric.conditionalPartitionEntropy_sentinel_of_restrict μ (probability μ r)
    (base r hpos) (measurable_base r hpos) γ hγ (code r γ) (measurable_code r γ hγ)
    (pastName R r hpos γ L) (measurable_pastName R r hr hpos γ hγ L)
    d hd (code_base r hpos γ) _ (one_div_pos.mpr hM)
  rw [he]
  exact probability_restrict_base μ r hr hpos K hK

end Foundations.Entropy.IntegerRoofTower


