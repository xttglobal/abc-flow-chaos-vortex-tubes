/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Invariance

/-! The actual admissible-subshift measure.

Forbidden transitions have null two-vertex cylinders, and the countable union
over integer times is null. Restricting by the measurable subtype embedding
then gives the actual subshift law. -/
noncomputable section
open scoped BigOperators
open MeasureTheory ProbabilityTheory Finset
namespace Foundations.Entropy.Markov
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- Integer paths whose consecutive vertices satisfy the specified edge relation. -/
def admissible (E : I → I → Prop) : Set (ℤ → I) := {x | ∀ k, E (x k) (x (k+1))}
/-- The actual subshift subtype, carrying its induced measurable structure. -/
abbrev SFT (E : I → I → Prop) := {x : ℤ → I // x ∈ admissible E}


theorem measurableSet_admissible (E : I → I → Prop) : MeasurableSet (admissible E) := by
  simp only [admissible, Set.setOf_forall]
  apply MeasurableSet.iInter
  intro k
  have hm : Measurable (fun x : ℤ → I => (x k, x (k+1))) := by fun_prop
  exact hm (MeasurableSet.of_discrete (s := {z : I × I | E z.1 z.2}))

namespace Data
variable (D : Data I)

theorem pathLaw_edge (a : ℤ) (i j : I) :
    D.pathLaw {x | x a = i ∧ x (a+1) = j} = ENNReal.ofReal (D.pi i * D.P i j) := by
  have hc := D.pathLaw_cyl a 1 ![i,j]
  simpa [cyl, Fin.forall_fin_two, blockWeight] using hc

/-- Every cylinder containing a zero transition has zero mass. -/
theorem pathLaw_cyl_zero_edge (a : ℤ) (n : ℕ) (w : Fin (n+1) → I)
    (k : Fin n) (hk : D.P (w k.castSucc) (w k.succ) = 0) :
    D.pathLaw (cyl a n w) = 0 := by
  rw [D.pathLaw_cyl, blockWeight, Finset.prod_eq_zero (Finset.mem_univ k) hk]
  simp

/-- Forbidden edges occur on a null set at every integer time. -/
theorem admissible_ae (E : I → I → Prop) (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    ∀ᵐ x ∂D.pathLaw, x ∈ admissible E := by
  change ∀ᵐ x ∂D.pathLaw, ∀ k, E (x k) (x (k+1))
  apply ae_all_iff.mpr
  intro k
  have h (i j : I) : ∀ᵐ x ∂D.pathLaw, x k = i → x (k+1) = j → E i j := by
    by_cases hij : E i j
    · exact Filter.Eventually.of_forall (fun _ _ _ => hij)
    · rw [ae_iff]
      have he : {x : ℤ → I | ¬ (x k = i → x (k+1) = j → E i j)} =
          {x | x k = i ∧ x (k+1) = j} := by ext x; simp [hij]
      rw [he, D.pathLaw_edge, hforbid i j hij]
      simp
  filter_upwards [ae_all_iff.mpr (fun i => ae_all_iff.mpr (h i))] with x hx
  exact hx (x k) (x (k+1)) rfl rfl

theorem pathLaw_admissible (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) : D.pathLaw (admissible E) = 1 := by
  rw [← D.pathLaw_univ]
  exact (ae_mem_iff_measure_eq (measurableSet_admissible E).nullMeasurableSet).mp
    (D.admissible_ae E hforbid)

/-- The admissible subtype is nonempty as a consequence of concentration. -/
theorem sft_nonempty (E : I → I → Prop) (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    Nonempty (SFT E) := by
  obtain ⟨x, hx⟩ := (D.admissible_ae E hforbid).exists
  exact ⟨⟨x,hx⟩⟩

/-- Comap along the actual subtype inclusion. -/
def subshiftLaw (E : I → I → Prop) : Measure (SFT E) :=
  D.pathLaw.comap (Subtype.val : SFT E → (ℤ → I))

/-- The subtype law pushes forward to the ambient path law exactly. -/
theorem map_subshiftLaw (E : I → I → Prop) (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    (D.subshiftLaw E).map Subtype.val = D.pathLaw := by
  rw [subshiftLaw, map_comap_subtype_coe (measurableSet_admissible E),
    Measure.restrict_eq_self_of_ae_mem (D.admissible_ae E hforbid)]

theorem subshiftLaw_univ (E : I → I → Prop) (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    D.subshiftLaw E Set.univ = 1 := by
  rw [subshiftLaw, comap_subtype_coe_apply (measurableSet_admissible E)]
  simpa only [Set.image_univ, Subtype.range_coe] using D.pathLaw_admissible E hforbid

theorem subshiftLaw_isProbability (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) : IsProbabilityMeasure (D.subshiftLaw E) :=
  ⟨D.subshiftLaw_univ E hforbid⟩

theorem subshiftLaw_cyl (E : I → I → Prop) (hforbid : ∀ i j, ¬ E i j → D.P i j = 0)
    (a : ℤ) (n : ℕ) (w : Fin (n+1) → I) :
    D.subshiftLaw E {x | x.val ∈ cyl a n w} = ENNReal.ofReal (blockWeight D n w) := by
  rw [← D.pathLaw_cyl a n w, ← D.map_subshiftLaw E hforbid,
    Measure.map_apply measurable_subtype_coe (measurableSet_cyl _ _ _)]
  rfl

end Data

/-- The shift on the actual admissible subtype. -/
def sftShift (E : I → I → Prop) (x : SFT E) : SFT E :=
  ⟨shift x.val, fun k => by simpa [shift, add_assoc] using x.property (k+1)⟩
/-- The inverse shift on the admissible subtype. -/
def sftUnshift (E : I → I → Prop) (x : SFT E) : SFT E :=
  ⟨unshift x.val, fun k => by simpa [unshift] using x.property (k-1)⟩

@[fun_prop] theorem measurable_sftShift (E : I → I → Prop) : Measurable (sftShift E) := by
  unfold sftShift
  exact ((measurable_shift (I := I)).comp
    (measurable_subtype_coe : Measurable (Subtype.val : SFT E → (ℤ → I)))).subtype_mk

namespace Data
variable (D : Data I)

/-- The subtype shift preserves the actual subtype measure. -/
theorem subshift_measurePreserving (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0) :
    MeasurePreserving (sftShift E) (D.subshiftLaw E) (D.subshiftLaw E) := by
  refine ⟨measurable_sftShift E, ?_⟩
  apply (MeasurableEmbedding.subtype_coe (measurableSet_admissible E)).map_injective
  rw [Measure.map_map measurable_subtype_coe (measurable_sftShift E), D.map_subshiftLaw E hforbid]
  change (D.subshiftLaw E).map (shift ∘ Subtype.val) = D.pathLaw
  rw [← Measure.map_map measurable_shift measurable_subtype_coe,
    D.map_subshiftLaw E hforbid, D.map_shift_pathLaw]

/-- Cylinder values determine the subtype measure as well. -/
theorem subshiftLaw_unique (E : I → I → Prop)
    (hforbid : ∀ i j, ¬ E i j → D.P i j = 0)
    (ν : Measure (SFT E)) (hν : ν Set.univ = 1)
    (hc : ∀ a n (w : Fin (n+1) → I),
      ν {x | x.val ∈ cyl a n w} = ENNReal.ofReal (blockWeight D n w)) :
    ν = D.subshiftLaw E := by
  apply (MeasurableEmbedding.subtype_coe (measurableSet_admissible E)).map_injective
  rw [D.map_subshiftLaw E hforbid]
  apply D.pathLaw_unique
  · rw [Measure.map_apply measurable_subtype_coe MeasurableSet.univ]
    simpa using hν
  · intro a n w
    rw [Measure.map_apply measurable_subtype_coe (measurableSet_cyl _ _ _)]
    exact hc a n w

end Data
end Foundations.Entropy.Markov
