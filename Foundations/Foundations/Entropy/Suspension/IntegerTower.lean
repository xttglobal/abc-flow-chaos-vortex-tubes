/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import Mathlib.MeasureTheory.Measure.Prod
import Mathlib.Dynamics.Ergodic.MeasurePreserving
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Count

/-! The literal positive integer-roof tower and its measurable automorphism.
No invariant measure or entropy identity is supplied or asserted here. -/
noncomputable section
open MeasureTheory Set
namespace Foundations.Entropy.IntegerRoofTower
variable {X : Type*} [MeasurableSpace X]

abbrev domain (r : X → ℕ) : Set (X × ℕ) := {z | z.2 < r z.1}

abbrev Space (r : X → ℕ) := {z : X × ℕ // z ∈ domain r}

def base (r : X → ℕ) (hpos : ∀ x, 0 < r x) (x : X) : Space r := ⟨(x,0),hpos x⟩

theorem measurable_base (r : X → ℕ) (hpos : ∀ x, 0 < r x) :
    Measurable (base r hpos) := (measurable_id.prodMk measurable_const).subtype_mk

def step (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : Space r) : Space r :=
  if h : z.val.2+1 < r z.val.1 then ⟨(z.val.1,z.val.2+1),h⟩
  else base r hpos (R z.val.1)

def prev (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : Space r) : Space r :=
  if h : z.val.2 = 0 then ⟨(R.symm z.val.1,r (R.symm z.val.1)-1),by
    change r (R.symm z.val.1)-1 < r (R.symm z.val.1); have := hpos (R.symm z.val.1); omega⟩
  else ⟨(z.val.1,z.val.2-1),by change z.val.2-1 < r z.val.1; have hz : z.val.2 < r z.val.1 := z.property; omega⟩

theorem prev_step (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : Space r) :
    prev R r hpos (step R r hpos z) = z := by
  by_cases h : z.val.2+1 < r z.val.1
  · simp only [step,dif_pos h,prev,Nat.add_eq_zero_iff,Nat.one_ne_zero,and_false,
      not_false_eq_true,dif_neg,Nat.add_sub_cancel]
  · have hz : z.val.2 < r z.val.1 := z.property
    have he : r z.val.1 - 1 = z.val.2 := by omega
    apply Subtype.ext
    simp [step,h,prev,base,he]

theorem step_prev (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (z : Space r) :
    step R r hpos (prev R r hpos z) = z := by
  by_cases h : z.val.2 = 0
  · have hp := hpos (R.symm z.val.1)
    have he : ¬ r (R.symm z.val.1)-1+1 < r (R.symm z.val.1) := by omega
    apply Subtype.ext
    simp only [prev,dif_pos h,step,dif_neg he,base,R.apply_symm_apply]
    exact Prod.ext rfl h.symm
  · have hz : z.val.2 < r z.val.1 := z.property
    have he : z.val.2-1+1 = z.val.2 := by omega
    apply Subtype.ext
    simp [prev,h,step,he,hz]

theorem measurable_step (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) : Measurable (step R r hpos) := by
  apply Measurable.subtype_mk
  have hx : Measurable (fun z : Space r => z.val.1) := measurable_fst.comp measurable_subtype_coe
  have hj : Measurable (fun z : Space r => z.val.2) := measurable_snd.comp measurable_subtype_coe
  have he : (fun z : Space r => (step R r hpos z).val) =
      fun z => if z.val.2+1 < r z.val.1 then (z.val.1,z.val.2+1) else (R z.val.1,0) := by
    funext z
    dsimp [step,base]
    split_ifs <;> rfl
  change Measurable (fun z : Space r => (step R r hpos z).val)
  rw [he]
  exact Measurable.ite (measurableSet_lt (hj.add_const 1) (hr.comp hx))
    (hx.prodMk (hj.add_const 1)) ((R.measurable.comp hx).prodMk measurable_const)

theorem measurable_prev (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) : Measurable (prev R r hpos) := by
  apply Measurable.subtype_mk
  have hx : Measurable (fun z : Space r => z.val.1) := measurable_fst.comp measurable_subtype_coe
  have hj : Measurable (fun z : Space r => z.val.2) := measurable_snd.comp measurable_subtype_coe
  have he : (fun z : Space r => (prev R r hpos z).val) =
      fun z => if z.val.2 = 0 then (R.symm z.val.1,r (R.symm z.val.1)-1)
        else (z.val.1,z.val.2-1) := by
    funext z
    dsimp [prev]
    split_ifs <;> rfl
  change Measurable (fun z : Space r => (prev R r hpos z).val)
  rw [he]
  exact Measurable.ite (measurableSet_eq_fun hj measurable_const)
    ((R.symm.measurable.comp hx).prodMk ((hr.comp (R.symm.measurable.comp hx)).sub_const 1))
    (hx.prodMk (hj.sub_const 1))

/-- At the top, move to the next base point; at other levels, move up one. -/
def equiv (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r) (hpos : ∀ x, 0 < r x) :
    Space r ≃ᵐ Space r where
  toFun := step R r hpos
  invFun := prev R r hpos
  left_inv := prev_step R r hpos
  right_inv := step_prev R r hpos
  measurable_toFun := measurable_step R r hr hpos
  measurable_invFun := measurable_prev R r hr hpos

@[simp] theorem equiv_apply (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (z : Space r) : equiv R r hr hpos z = step R r hpos z := rfl

@[simp] theorem equiv_symm_apply (R : X ≃ᵐ X) (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) (z : Space r) : (equiv R r hr hpos).symm z = prev R r hpos z := rfl

/-- A base point reaches each strictly intermediate level at its literal integer time. -/
theorem iterate_base_before_return (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (x : X) (j : ℕ) (hj : j < r x) :
    (step R r hpos)^[j] (base r hpos x) = ⟨(x,j),hj⟩ := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [Function.iterate_succ_apply',ih (by omega)]
    simp only [step,dif_pos hj]

/-- The first return time to level zero is the actual integer roof. -/
theorem iterate_base_return (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x) (x : X) :
    (step R r hpos)^[r x] (base r hpos x) = base r hpos (R x) := by
  have he : r x = (r x-1)+1 := by have := hpos x; omega
  rw [he,Function.iterate_succ_apply',iterate_base_before_return R r hpos x (r x-1)
    (by have := hpos x; omega)]
  simp [step,show ¬ r x-1+1 < r x by omega]

theorem measurable_domain (r : X → ℕ) (hr : Measurable r) : MeasurableSet (domain r) :=
  measurableSet_lt measurable_snd (hr.comp measurable_fst)

/-- Unnormalized literal product-counting tower measure. -/
def towerMeasure (μ : Measure X) (r : X → ℕ) : Measure (Space r) :=
  (μ.prod Measure.count).comap Subtype.val

theorem towerMeasure_map_coe (μ : Measure X) (r : X → ℕ) (hr : Measurable r) :
    (towerMeasure μ r).map Subtype.val = (μ.prod Measure.count).restrict (domain r) :=
  map_comap_subtype_coe (measurable_domain r hr) _

theorem roof_integrable (μ : Measure X) [IsFiniteMeasure μ] (r : X → ℕ)
    (hr : Measurable r) (K : ℕ) (hK : ∀ x, r x ≤ K) : Integrable (fun x => (r x : ℝ)) μ := by
  apply (integrable_const (K : ℝ)).mono' ((measurable_of_countable (fun n : ℕ => (n : ℝ))).comp hr).aestronglyMeasurable
  exact ae_of_all _ (fun x => by simpa only [Function.comp_apply,Real.norm_natCast] using (Nat.cast_le.mpr (hK x) : (r x : ℝ) ≤ K))

theorem roof_mean_bounds (μ : Measure X) [IsProbabilityMeasure μ] (r : X → ℕ)
    (hr : Measurable r) (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) :
    1 ≤ (∫ x, (r x : ℝ) ∂μ) ∧ (∫ x, (r x : ℝ) ∂μ) ≤ K := by
  have hi := roof_integrable μ r hr K hK
  constructor
  · simpa using integral_mono (integrable_const (1 : ℝ)) hi
      (fun x => by
        change (1 : ℝ) ≤ (r x : ℝ)
        have hn : (1 : ℕ) ≤ r x := hpos x
        exact_mod_cast hn)
  · simpa using integral_mono hi (integrable_const (K : ℝ))
      (fun x => (Nat.cast_le.mpr (hK x) : (r x : ℝ) ≤ K))

theorem towerMeasure_mass (μ : Measure X) [IsFiniteMeasure μ] (r : X → ℕ)
    (hr : Measurable r) (K : ℕ) (hK : ∀ x, r x ≤ K) :
    towerMeasure μ r univ = ENNReal.ofReal (∫ x, (r x : ℝ) ∂μ) := by
  have hmass := comap_subtype_coe_apply (measurable_domain r hr)
    (μ.prod (Measure.count : Measure ℕ)) (univ : Set (domain r))
  simp only [image_univ,Subtype.range_coe] at hmass
  change towerMeasure μ r univ = (μ.prod Measure.count) (domain r) at hmass
  rw [hmass,Measure.prod_apply (measurable_domain r hr)]
  change (∫⁻ x, Measure.count {j : ℕ | (x,j) ∈ domain r} ∂μ) = _
  have he (x : X) : Measure.count {j : ℕ | (x,j) ∈ domain r} = (r x : ENNReal) := by
    have hs : {j : ℕ | (x,j) ∈ domain r} = (↑(Finset.range (r x)) : Set ℕ) := by
      ext j
      simp [domain]
    rw [hs,Measure.count_apply_finset,Finset.card_range]
  simp_rw [he]
  simpa only [ENNReal.ofReal_natCast] using
    (ofReal_integral_eq_lintegral_ofReal (roof_integrable μ r hr K hK)
      (ae_of_all _ (fun x => Nat.cast_nonneg (r x)))).symm

def probability (μ : Measure X) (r : X → ℕ) : Measure (Space r) :=
  (ENNReal.ofReal (∫ x, (r x : ℝ) ∂μ))⁻¹ • towerMeasure μ r

theorem probability_isProbability (μ : Measure X) [IsProbabilityMeasure μ] (r : X → ℕ)
    (hr : Measurable r) (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) :
    IsProbabilityMeasure (probability μ r) := by
  have hM : 0 < ∫ x, (r x : ℝ) ∂μ := lt_of_lt_of_le zero_lt_one (roof_mean_bounds μ r hr hpos K hK).1
  constructor
  rw [probability,Measure.smul_apply,smul_eq_mul,towerMeasure_mass μ r hr K hK]
  exact ENNReal.inv_mul_cancel (ENNReal.ofReal_pos.mpr hM).ne' ENNReal.ofReal_ne_top

/-- No positive time below the roof has returned to level zero. -/
theorem no_earlier_base_return (R : X ≃ᵐ X) (r : X → ℕ) (hpos : ∀ x, 0 < r x)
    (x : X) (j : ℕ) (hj0 : 0 < j) (hj : j < r x) :
    ((step R r hpos)^[j] (base r hpos x)).val.2 ≠ 0 := by
  rw [iterate_base_before_return R r hpos x j hj]
  exact hj0.ne'

/-- Restricting the literal tower measure to level zero recovers exactly the
original base measure, with no roof size bias. -/
theorem towerMeasure_restrict_base (μ : Measure X) [SFinite μ] (r : X → ℕ) (hr : Measurable r)
    (hpos : ∀ x, 0 < r x) :
    (towerMeasure μ r).restrict {z | z.val.2 = 0} = μ.map (base r hpos) := by
  apply (MeasurableEmbedding.subtype_coe (measurable_domain r hr)).map_injective
  let A : Set (X × ℕ) := univ ×ˢ {0}
  have hA : MeasurableSet A := MeasurableSet.univ.prod (measurableSet_singleton 0)
  have hsub : A ⊆ domain r := by
    intro z hz
    have hz0 : z.2 = 0 := hz.2
    simpa only [domain,mem_setOf_eq,hz0] using hpos z.1
  have hpre : (Subtype.val : Space r → X × ℕ) ⁻¹' A = {z | z.val.2 = 0} := by
    ext z
    change (True ∧ z.val.2 = 0) ↔ z.val.2 = 0
    exact and_iff_right trivial
  have he := Measure.restrict_map (μ := towerMeasure μ r) measurable_subtype_coe hA
  rw [hpre] at he
  rw [← he,towerMeasure_map_coe μ r hr,Measure.restrict_restrict_of_subset hsub]
  change (μ.prod Measure.count).restrict (univ ×ˢ {0}) = _
  rw [← Measure.prod_restrict,Measure.restrict_univ,Measure.restrict_singleton,
    Measure.count_singleton,one_smul,Measure.prod_dirac,
    Measure.map_map measurable_subtype_coe (measurable_base r hpos)]
  rfl

/-- The normalized level-zero restriction is (1/actual mean roof) times the
pushforward of the same base probability. This includes mean roof one. -/
theorem probability_restrict_base (μ : Measure X) [IsProbabilityMeasure μ] (r : X → ℕ)
    (hr : Measurable r) (hpos : ∀ x, 0 < r x) (K : ℕ) (hK : ∀ x, r x ≤ K) :
    (probability μ r).restrict {z | z.val.2 = 0} =
      ENNReal.ofReal (1 / (∫ x, (r x : ℝ) ∂μ)) • μ.map (base r hpos) := by
  have hM : 0 < ∫ x, (r x : ℝ) ∂μ := lt_of_lt_of_le zero_lt_one (roof_mean_bounds μ r hr hpos K hK).1
  rw [probability,Measure.restrict_smul,towerMeasure_restrict_base μ r hr hpos,
    one_div,ENNReal.ofReal_inv_of_pos hM]

end Foundations.Entropy.IntegerRoofTower


