/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturn
import ABCFlow.ClosedOrbits

/-!
Actual first-return data on a compact subset of N0 determine a closed partial
map. Its full two-sided orbit space is homeomorphic to an actual invariant
subset of the torus. The domain need not map into itself.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

structure CompactReturnData where
  domain : Set Torus
  compact : IsCompact domain
  subset_N0 : domain ⊆ N0
  time : domain → ℝ
  continuous_time : Continuous time
  firstReturn : ∀ x : domain, IsFirstReturn N0 x (time x)

namespace CompactReturnData

noncomputable def returnPoint (D : CompactReturnData) (x : D.domain) : Torus :=
  torusFlow (D.time x) x

theorem returnPoint_continuous (D : CompactReturnData) : Continuous D.returnPoint :=
  torusFlow.continuous D.continuous_time continuous_subtype_val

theorem returnPoint_injective (D : CompactReturnData) : Function.Injective D.returnPoint :=
  firstReturn_injective D.subset_N0 D.time D.firstReturn

def relation (D : CompactReturnData) : Set (D.domain × D.domain) :=
  {p | D.returnPoint p.1 = (p.2 : Torus)}

theorem relation_closed (D : CompactReturnData) : IsClosed D.relation :=
  isClosed_eq (D.returnPoint_continuous.comp continuous_fst)
    (continuous_subtype_val.comp continuous_snd)

theorem relation_forward (D : CompactReturnData) {x y z : D.domain}
    (hxy : (x, y) ∈ D.relation) (hxz : (x, z) ∈ D.relation) : y = z :=
  Subtype.ext (hxy.symm.trans hxz)

theorem relation_backward (D : CompactReturnData) {x y z : D.domain}
    (hyx : (y, x) ∈ D.relation) (hzx : (z, x) ∈ D.relation) : y = z :=
  D.returnPoint_injective (hyx.trans hzx.symm)

abbrev Orbit (D : CompactReturnData) := ClosedOrbits.orbits D.relation

def zeroPoint (D : CompactReturnData) (x : D.Orbit) : Torus := x.val 0

theorem zeroPoint_continuous (D : CompactReturnData) : Continuous D.zeroPoint :=
  continuous_subtype_val.comp ((continuous_apply 0).comp continuous_subtype_val)

theorem zeroPoint_injective (D : CompactReturnData) : Function.Injective D.zeroPoint := by
  intro x y h
  apply ClosedOrbits.eval_zero_injective D.relation_forward D.relation_backward
  exact Subtype.ext h

def invariantSet (D : CompactReturnData) : Set Torus := range D.zeroPoint

theorem invariantSet_compact (D : CompactReturnData) : IsCompact D.invariantSet := by
  letI : CompactSpace D.domain := isCompact_iff_compactSpace.mp D.compact
  letI : CompactSpace D.Orbit :=
    isCompact_iff_compactSpace.mp (ClosedOrbits.orbits_compact D.relation_closed)
  exact isCompact_range D.zeroPoint_continuous

theorem invariantSet_subset_N0 (D : CompactReturnData) : D.invariantSet ⊆ N0 := by
  rintro x ⟨o, rfl⟩
  exact D.subset_N0 (o.val 0).property

noncomputable def orbitHomeomorph (D : CompactReturnData) : D.Orbit ≃ₜ D.invariantSet := by
  letI : CompactSpace D.domain := isCompact_iff_compactSpace.mp D.compact
  letI : CompactSpace D.Orbit :=
    isCompact_iff_compactSpace.mp (ClosedOrbits.orbits_compact D.relation_closed)
  apply Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofInjective D.zeroPoint D.zeroPoint_injective)
  exact D.zeroPoint_continuous.subtype_mk _

theorem orbitHomeomorph_apply (D : CompactReturnData) (x : D.Orbit) :
    (D.orbitHomeomorph x : Torus) = D.zeroPoint x := rfl

theorem zeroPoint_symm (D : CompactReturnData) (x : D.invariantSet) :
    D.zeroPoint (D.orbitHomeomorph.symm x) = (x : Torus) :=
  congrArg Subtype.val (D.orbitHomeomorph.apply_symm_apply x)

noncomputable def returnMap (D : CompactReturnData) : D.invariantSet ≃ₜ D.invariantSet :=
  D.orbitHomeomorph.symm.trans ((ClosedOrbits.shift D.relation).trans D.orbitHomeomorph)

noncomputable def returnTime (D : CompactReturnData) (x : D.invariantSet) : ℝ :=
  D.time ((D.orbitHomeomorph.symm x).val 0)

theorem returnTime_continuous (D : CompactReturnData) : Continuous D.returnTime :=
  D.continuous_time.comp
    (((continuous_apply 0).comp continuous_subtype_val).comp D.orbitHomeomorph.symm.continuous)

theorem returnTime_firstReturn (D : CompactReturnData) (x : D.invariantSet) :
    IsFirstReturn N0 x (D.returnTime x) := by
  have h := D.firstReturn ((D.orbitHomeomorph.symm x).val 0)
  change IsFirstReturn N0 (D.zeroPoint (D.orbitHomeomorph.symm x)) (D.returnTime x) at h
  rwa [D.zeroPoint_symm] at h

theorem returnMap_eq_flow (D : CompactReturnData) (x : D.invariantSet) :
    (D.returnMap x : Torus) = torusFlow (D.returnTime x) x := by
  have ho := (D.orbitHomeomorph.symm x).property 0
  change D.returnPoint ((D.orbitHomeomorph.symm x).val 0) =
    ((D.orbitHomeomorph.symm x).val 1 : Torus) at ho
  calc
    (D.returnMap x : Torus) = D.zeroPoint (ClosedOrbits.shift D.relation
        (D.orbitHomeomorph.symm x)) := rfl
    _ = D.returnPoint ((D.orbitHomeomorph.symm x).val 0) := ho.symm
    _ = torusFlow (D.returnTime x) (D.zeroPoint (D.orbitHomeomorph.symm x)) := rfl
    _ = torusFlow (D.returnTime x) x := congrArg (torusFlow (D.returnTime x)) (D.zeroPoint_symm x)

end CompactReturnData
end ABCFlow
