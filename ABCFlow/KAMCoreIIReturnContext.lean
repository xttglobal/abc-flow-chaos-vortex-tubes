/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRawPacketAssembly
import ABCFlow.KAMCoreIIPrecise.Field

/-! The actual core-II coefficient context for raw return conversion.
All memberships hold throughout the original recorded rectangle. Retained
trigonometric/field certificates are reused, without integration replay. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.CoreIIReturnContext

open RationalInterval ScaledFlowJointInterval

def context : RawPacketAssembly.Context where
  piBox := TrigInterval.piBounds
  speedBox := KAMCoreIIPrecise.speedBox
  sine := fun i => (KAMCoreIIPrecise.sinBox i).toRational 18446744073709551616
  cosine := fun i => (KAMCoreIIPrecise.cosBox i).toRational 18446744073709551616
  fieldBox := fun i => (KAMCoreIIPrecise.fieldBox i).dividePositive TrigInterval.piBounds
  rows := ![KAMCoreIIPrecise.coefficientBoxA, KAMCoreIIPrecise.coefficientBoxB]

theorem sine_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    Mem context.sine (fun i => Real.sin ((Real.pi • chart .ii m) i)) := by
  intro i
  exact mem_of_included (KAMCoreIIPrecise.sin_included i)
    (TrigInterval.reducedSin_mem 32 (KAMCoreIIPrecise.source_mem m hm i)
      (KAMCoreIIPrecise.sourceWinding i) (KAMCoreIIPrecise.sourceReflect i))

theorem cosine_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    Mem context.cosine (fun i => Real.cos ((Real.pi • chart .ii m) i)) := by
  intro i
  exact mem_of_included (KAMCoreIIPrecise.cos_included i)
    (TrigInterval.reducedCos_mem 32 (KAMCoreIIPrecise.source_mem m hm i)
      (KAMCoreIIPrecise.sourceWinding i) (KAMCoreIIPrecise.sourceReflect i))

theorem field_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) :
    Mem context.fieldBox (scaledField (chart .ii m)) := by
  intro i
  change Real.pi⁻¹ * field (Real.pi • chart .ii m) i ∈
    (KAMCoreIIPrecise.fieldBox i).dividePositive TrigInterval.piBounds
  have hp : 0 < TrigInterval.piBounds.lo := by decide +kernel
  have h := dividePositive_mem hp (KAMCoreIIPrecise.field_mem m hm i) TrigInterval.pi_mem
  simpa only [div_eq_mul_inv, mul_comm] using h

theorem rows_mem (m : Plane) (hm : m ∈ recordedFixedBox .ii) (i : Fin 2) :
    Mem (context.rows i) (RawReturnProjection.row (field (Real.pi • chart .ii m)) i) := by
  obtain ⟨ha,hb⟩ := KAMCoreIIPrecise.coefficient_mem m hm
  fin_cases i
  · exact ha
  · exact hb

theorem valid (m : Plane) (hm : m ∈ recordedFixedBox .ii) : context.Valid m := by
  refine ⟨TrigInterval.pi_mem, ?_, KAMCoreIIPrecise.speed_mem m hm,
    sine_mem m hm, cosine_mem m hm, field_mem m hm, rows_mem m hm⟩
  change 0 < KAMCoreIIPrecise.speedBox.lo
  decide +kernel

end ABCFlow.KAM.CoreIIReturnContext

