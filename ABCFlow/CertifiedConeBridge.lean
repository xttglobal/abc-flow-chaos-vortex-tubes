/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedConsequences
import ABCFlow.ConeSecants
import ABCFlow.ChartSymbolicSystem

/-! The exact derivative-enclosure input for conjugacy on the certified chart orbit system.
The predicate below is derivative membership in explicit rational boxes. It
is not a synonym for hyperbolicity, conjugacy, or the desired conclusion.
This module takes it as a hypothesis. -/
set_option autoImplicit false
namespace ABCFlow

/-- Membership of the actual event derivative on every closed source square. -/
def CertifiedConeDerivativeBounds : Prop :=
  ∀ e : Fin 9, ConeSecants.Encloses (legWindows e).mapDerivative HSet.square
    (ConeHullCertificate.recorded e)

theorem certified_secant_cone (h : CertifiedConeDerivativeBounds) :
    ChartSymbolicSystem.SecantCone certifiedLegData (3 / 10) := by
  intro e u v
  simpa only [certifiedLegData, sectionLegDataOfWindows, Rat.cast_div,
    Rat.cast_ofNat] using
    ConeSecants.event_secant_cone (legWindows e) (ConeHullCertificate.recorded e)
      (3 / 10) (ConeHullCertificate.recorded_check e) (h e) u v

/-- The coding is a homeomorphism onto the full two-sided graph shift, given
actual derivative membership. The map is a physical first return;
its physical-flow identity is `ChartSymbolicSystem.returnMap_eq_flow`. -/
noncomputable def certifiedGraphConjugacy (h : CertifiedConeDerivativeBounds) :
    ChartSymbolicSystem.invariantSet certifiedLegData ≃ₜ ChartSymbolicSystem.admissible :=
  ChartSymbolicSystem.codeHomeomorph certifiedLegData (by norm_num : (0 : ℝ) < 3 / 10)
    (certified_secant_cone h)

theorem certifiedGraphConjugacy_semiconj (h : CertifiedConeDerivativeBounds) :
    Function.Semiconj (certifiedGraphConjugacy h)
      (ChartSymbolicSystem.returnMap certifiedLegData) ChartSymbolicSystem.symbolicShift :=
  ChartSymbolicSystem.codeHomeomorph_semiconj certifiedLegData
    (by norm_num : (0 : ℝ) < 3 / 10) (certified_secant_cone h)

end ABCFlow
