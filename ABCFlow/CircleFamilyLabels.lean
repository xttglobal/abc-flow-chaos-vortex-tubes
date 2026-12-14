/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CircleAreaTopology
import ABCFlow.RadialDiskSeparation
import Mathlib.Topology.Homeomorph.Lemmas

/-! Compact radial families have continuous exact area-label coordinates. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

def familyUnion (A : Set C(Circle, ℝ)) : Set ℂ := ⋃ ρ ∈ A, graph ρ

theorem family_union_range (A : Set C(Circle, ℝ)) :
    familyUnion A = range (fun p : A × Circle => p.1.val p.2 • (p.2 : ℂ)) := by
  ext z
  constructor
  · intro hz
    obtain ⟨ρ, hρ⟩ := mem_iUnion.mp hz
    obtain ⟨hρ, u, hu⟩ := mem_iUnion.mp hρ
    exact ⟨(⟨ρ,hρ⟩,u),hu⟩
  · rintro ⟨⟨ρ,u⟩,rfl⟩
    exact mem_iUnion.mpr ⟨ρ.val,mem_iUnion.mpr ⟨ρ.property,⟨u,rfl⟩⟩⟩

theorem family_union_compact {A : Set C(Circle, ℝ)} (hA : IsCompact A) :
    IsCompact (familyUnion A) := by
  letI : CompactSpace A := isCompact_iff_compactSpace.mp hA
  rw [family_union_range]
  have heval : Continuous (fun p : A × Circle => p.1.val p.2) :=
    continuous_eval.comp
      ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd)
  exact isCompact_range (heval.smul (continuous_subtype_val.comp continuous_snd))

structure CompactRadialFamily where
  radii : Set C(Circle, ℝ)
  compact : IsCompact radii
  positive : ∀ ρ ∈ radii, ∀ w, 0 < ρ w
  ordered : ∀ ρ ∈ radii, ∀ σ ∈ radii, (∀ w, ρ w ≤ σ w) ∨ (∀ w, σ w ≤ ρ w)

namespace CompactRadialFamily
variable (F : CompactRadialFamily)

def labels : Set ℝ := range (fun ρ : F.radii => circleArea ρ.val)

def labelEquiv : F.radii ≃ₜ F.labels :=
  (circle_area_closedEmbedding F.compact
    (fun ρ hρ w => (F.positive ρ hρ w).le) F.ordered).isEmbedding.toHomeomorph

def leaf (a : F.labels) : C(Circle, ℝ) := (F.labelEquiv.symm a).val

theorem labels_compact : IsCompact F.labels := by
  letI : CompactSpace F.radii := isCompact_iff_compactSpace.mp F.compact
  exact isCompact_range (circle_area_continuous.comp continuous_subtype_val)

theorem leaf_continuous : Continuous F.leaf :=
  continuous_subtype_val.comp F.labelEquiv.symm.continuous

theorem leaf_mem (a : F.labels) : F.leaf a ∈ F.radii := (F.labelEquiv.symm a).property

theorem leaf_label (a : F.labels) : circleArea (F.leaf a) = a.val := by
  exact congrArg (fun b : F.labels => b.val) (F.labelEquiv.apply_symm_apply a)

theorem label_le_iff (ρ σ : F.radii) :
    circleArea ρ.val ≤ circleArea σ.val ↔ ∀ w, ρ.val w ≤ σ.val w := by
  constructor
  · intro h
    rcases F.ordered ρ.val ρ.property σ.val σ.property with hl | hr
    · exact hl
    · have he := le_antisymm h
        (circle_area_mono (fun w => (F.positive σ.val σ.property w).le) hr)
      have hh := circle_area_injOn
        (fun r hr w => (F.positive r hr w).le) F.ordered ρ.property σ.property he
      intro w
      rw [hh]
  · exact circle_area_mono (fun w => (F.positive ρ.val ρ.property w).le)

theorem leaf_mono {a b : F.labels} (hab : a.val ≤ b.val) :
    ∀ w, F.leaf a w ≤ F.leaf b w := by
  apply (F.label_le_iff (F.labelEquiv.symm a) (F.labelEquiv.symm b)).mp
  change circleArea (F.leaf a) ≤ circleArea (F.leaf b)
  rwa [F.leaf_label, F.leaf_label]

theorem leaf_range : range F.leaf = F.radii := by
  ext ρ
  constructor
  · rintro ⟨a,rfl⟩
    exact F.leaf_mem a
  · intro hρ
    refine ⟨F.labelEquiv ⟨ρ,hρ⟩,?_⟩
    change (F.labelEquiv.symm (F.labelEquiv ⟨ρ,hρ⟩)).val = ρ
    rw [F.labelEquiv.symm_apply_apply]

end CompactRadialFamily
end ABCFlow.RadialGeometry

