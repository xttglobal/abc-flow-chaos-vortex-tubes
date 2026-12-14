/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIAffineInit
import ABCFlow.KAMCoreIIAffinePhysical
import ABCFlow.KAMSelectedHigherOnly
import ABCFlow.KAMCompactFlux
import ABCFlow.KAMExactCanonicalTwist
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 4000000
noncomputable section
namespace ABCFlow.KAM.CoreIIAffineInputs
open CoreIIAffinePhysical CoreIIAffine

def symmetric (r : ℚ) : RationalInterval := ⟨-r,r⟩
theorem symmetric_mem {r : ℚ} {x : ℝ} (h : |x| ≤ (r : ℝ)) : x ∈ symmetric r := by
  change ((-r : ℚ) : ℝ) ≤ x ∧ x ≤ (r : ℝ)
  rw [Rat.cast_neg]
  exact abs_le.mp h

def actualInput {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood .ii m T)
    (z : ℂ) (c : Coordinates m) : Fin dimension → ℝ := ![c.h 0 0,
  c.h 0 1,
  c.h 0 2,
  c.h 1 0,
  c.h 1 1,
  c.h 1 2,
  c.h 2 0,
  c.h 2 1,
  c.h 2 2,
  c.k 0 0,
  c.k 0 1,
  c.k 0 2,
  c.k 1 0,
  c.k 1 1,
  c.k 1 2,
  c.k 2 0,
  c.k 2 1,
  c.k 2 2,
  c.k 3 0,
  c.k 3 1,
  c.k 3 2,
  Real.pi,
  row m 0 0,
  row m 0 1,
  row m 0 2,
  row m 1 0,
  row m 1 1,
  row m 1 2,
  ReturnEventJet.source1 .ii T m (fluxAxis 0) 0,
  ReturnEventJet.source1 .ii T m (fluxAxis 0) 1,
  ReturnEventJet.source1 .ii T m (fluxAxis 0) 2,
  ReturnEventJet.source1 .ii T m (fluxAxis 1) 0,
  ReturnEventJet.source1 .ii T m (fluxAxis 1) 1,
  ReturnEventJet.source1 .ii T m (fluxAxis 1) 2,
  scaledField (chart .ii m) 0,
  scaledField (chart .ii m) 1,
  scaledField (chart .ii m) 2,
  coreIIEvent (field (Real.pi • chart .ii m)),
  Real.sin ((Real.pi • chart .ii m) 0),
  Real.sin ((Real.pi • chart .ii m) 1),
  Real.sin ((Real.pi • chart .ii m) 2),
  Real.cos ((Real.pi • chart .ii m) 0),
  Real.cos ((Real.pi • chart .ii m) 1),
  Real.cos ((Real.pi • chart .ii m) 2),
  errorH m T 0 0,
  errorH m T 0 1,
  errorH m T 0 2,
  errorH m T 1 0,
  errorH m T 1 1,
  errorH m T 1 2,
  errorH m T 2 0,
  errorH m T 2 1,
  errorH m T 2 2,
  projectedErrorH m T 0 0,
  projectedErrorH m T 0 1,
  projectedErrorH m T 1 0,
  projectedErrorH m T 1 1,
  projectedErrorH m T 2 0,
  projectedErrorH m T 2 1,
  projectedErrorK m T 0 0,
  projectedErrorK m T 0 1,
  projectedErrorK m T 1 0,
  projectedErrorK m T 1 1,
  projectedErrorK m T 2 0,
  projectedErrorK m T 2 1,
  projectedErrorK m T 3 0,
  projectedErrorK m T 3 1,
  N.rawColumn 0 0,
  N.rawColumn 0 1,
  N.rawColumn 1 0,
  N.rawColumn 1 1,
  FluxDensityBounds.values .ii m 0,
  FluxDensityBounds.values .ii m 1,
  FluxDensityBounds.values .ii m 2,
  FluxDensityBounds.values .ii m 3,
  FluxDensityBounds.values .ii m 4,
  FluxDensityBounds.values .ii m 5,
  z.re,
  z.im]

def originalBox : Fin dimension → RationalInterval := ![Hbox 0 0,
  Hbox 0 1,
  Hbox 0 2,
  Hbox 1 0,
  Hbox 1 1,
  Hbox 1 2,
  Hbox 2 0,
  Hbox 2 1,
  Hbox 2 2,
  Kbox 0 0,
  Kbox 0 1,
  Kbox 0 2,
  Kbox 1 0,
  Kbox 1 1,
  Kbox 1 2,
  Kbox 2 0,
  Kbox 2 1,
  Kbox 2 2,
  Kbox 3 0,
  Kbox 3 1,
  Kbox 3 2,
  TrigInterval.piBounds,
  CoreIIReturnContext.context.rows 0 0,
  CoreIIReturnContext.context.rows 0 1,
  CoreIIReturnContext.context.rows 0 2,
  CoreIIReturnContext.context.rows 1 0,
  CoreIIReturnContext.context.rows 1 1,
  CoreIIReturnContext.context.rows 1 2,
  CoreIIReturnFirstJets.returnWorld 0 0,
  CoreIIReturnFirstJets.returnWorld 0 1,
  CoreIIReturnFirstJets.returnWorld 0 2,
  CoreIIReturnFirstJets.returnWorld 1 0,
  CoreIIReturnFirstJets.returnWorld 1 1,
  CoreIIReturnFirstJets.returnWorld 1 2,
  CoreIIReturnContext.context.fieldBox 0,
  CoreIIReturnContext.context.fieldBox 1,
  CoreIIReturnContext.context.fieldBox 2,
  CoreIIReturnContext.context.speedBox,
  CoreIIReturnContext.context.sine 0,
  CoreIIReturnContext.context.sine 1,
  CoreIIReturnContext.context.sine 2,
  CoreIIReturnContext.context.cosine 0,
  CoreIIReturnContext.context.cosine 1,
  CoreIIReturnContext.context.cosine 2,
  symmetric (hRadius 0),
  symmetric (hRadius 0),
  symmetric (hRadius 0),
  symmetric (hRadius 1),
  symmetric (hRadius 1),
  symmetric (hRadius 1),
  symmetric (hRadius 2),
  symmetric (hRadius 2),
  symmetric (hRadius 2),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 0),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 0),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 1),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 1),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 2),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 2),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 0),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 0),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 1),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 1),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 2),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 2),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 3),
  symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 3),
  SelectedNumerator.P.A 0 0,
  SelectedNumerator.P.A 0 1,
  SelectedNumerator.P.A 1 0,
  SelectedNumerator.P.A 1 1,
  CompactFlux.boxes 0,
  CompactFlux.boxes 1,
  CompactFlux.boxes 2,
  CompactFlux.boxes 3,
  CompactFlux.boxes 4,
  CompactFlux.boxes 5,
  SelectedNumerator.Z.re,
  SelectedNumerator.Z.im]

def seedBox (i : Fin dimension) : RationalInterval := ⟨seedCenter i-seedRadius i,seedCenter i+seedRadius i⟩
theorem original_included (i : Fin dimension) : (originalBox i).Included (seedBox i) := by
  fin_cases i <;> decide +kernel

theorem original_mem {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (hA : ∀ j, FluxJetBounds.Mem (N.rawColumn j) (SelectedNumerator.P.A j))
    (z : ℂ) (hz : z ∈ SelectedNumerator.Z) (c : Coordinates m) (i : Fin dimension) :
    actualInput N z c i ∈ originalBox i := by
  fin_cases i
  · change c.h 0 0 ∈ Hbox 0 0
    exact c.h_mem 0 0
  · change c.h 0 1 ∈ Hbox 0 1
    exact c.h_mem 0 1
  · change c.h 0 2 ∈ Hbox 0 2
    exact c.h_mem 0 2
  · change c.h 1 0 ∈ Hbox 1 0
    exact c.h_mem 1 0
  · change c.h 1 1 ∈ Hbox 1 1
    exact c.h_mem 1 1
  · change c.h 1 2 ∈ Hbox 1 2
    exact c.h_mem 1 2
  · change c.h 2 0 ∈ Hbox 2 0
    exact c.h_mem 2 0
  · change c.h 2 1 ∈ Hbox 2 1
    exact c.h_mem 2 1
  · change c.h 2 2 ∈ Hbox 2 2
    exact c.h_mem 2 2
  · change c.k 0 0 ∈ Kbox 0 0
    exact c.k_mem 0 0
  · change c.k 0 1 ∈ Kbox 0 1
    exact c.k_mem 0 1
  · change c.k 0 2 ∈ Kbox 0 2
    exact c.k_mem 0 2
  · change c.k 1 0 ∈ Kbox 1 0
    exact c.k_mem 1 0
  · change c.k 1 1 ∈ Kbox 1 1
    exact c.k_mem 1 1
  · change c.k 1 2 ∈ Kbox 1 2
    exact c.k_mem 1 2
  · change c.k 2 0 ∈ Kbox 2 0
    exact c.k_mem 2 0
  · change c.k 2 1 ∈ Kbox 2 1
    exact c.k_mem 2 1
  · change c.k 2 2 ∈ Kbox 2 2
    exact c.k_mem 2 2
  · change c.k 3 0 ∈ Kbox 3 0
    exact c.k_mem 3 0
  · change c.k 3 1 ∈ Kbox 3 1
    exact c.k_mem 3 1
  · change c.k 3 2 ∈ Kbox 3 2
    exact c.k_mem 3 2
  · change Real.pi ∈ TrigInterval.piBounds
    exact TrigInterval.pi_mem
  · change row m 0 0 ∈ CoreIIReturnContext.context.rows 0 0
    exact CoreIIReturnContext.rows_mem m hm 0 0
  · change row m 0 1 ∈ CoreIIReturnContext.context.rows 0 1
    exact CoreIIReturnContext.rows_mem m hm 0 1
  · change row m 0 2 ∈ CoreIIReturnContext.context.rows 0 2
    exact CoreIIReturnContext.rows_mem m hm 0 2
  · change row m 1 0 ∈ CoreIIReturnContext.context.rows 1 0
    exact CoreIIReturnContext.rows_mem m hm 1 0
  · change row m 1 1 ∈ CoreIIReturnContext.context.rows 1 1
    exact CoreIIReturnContext.rows_mem m hm 1 1
  · change row m 1 2 ∈ CoreIIReturnContext.context.rows 1 2
    exact CoreIIReturnContext.rows_mem m hm 1 2
  · change ReturnEventJet.source1 .ii T m (fluxAxis 0) 0 ∈ CoreIIReturnFirstJets.returnWorld 0 0
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 0 0
  · change ReturnEventJet.source1 .ii T m (fluxAxis 0) 1 ∈ CoreIIReturnFirstJets.returnWorld 0 1
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 0 1
  · change ReturnEventJet.source1 .ii T m (fluxAxis 0) 2 ∈ CoreIIReturnFirstJets.returnWorld 0 2
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 0 2
  · change ReturnEventJet.source1 .ii T m (fluxAxis 1) 0 ∈ CoreIIReturnFirstJets.returnWorld 1 0
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 1 0
  · change ReturnEventJet.source1 .ii T m (fluxAxis 1) 1 ∈ CoreIIReturnFirstJets.returnWorld 1 1
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 1 1
  · change ReturnEventJet.source1 .ii T m (fluxAxis 1) 2 ∈ CoreIIReturnFirstJets.returnWorld 1 2
    exact CoreIIReturnFirstJets.source1_mem m hm T hT 1 2
  · change scaledField (chart .ii m) 0 ∈ CoreIIReturnContext.context.fieldBox 0
    exact CoreIIReturnContext.field_mem m hm 0
  · change scaledField (chart .ii m) 1 ∈ CoreIIReturnContext.context.fieldBox 1
    exact CoreIIReturnContext.field_mem m hm 1
  · change scaledField (chart .ii m) 2 ∈ CoreIIReturnContext.context.fieldBox 2
    exact CoreIIReturnContext.field_mem m hm 2
  · change coreIIEvent (field (Real.pi • chart .ii m)) ∈ CoreIIReturnContext.context.speedBox
    exact (CoreIIReturnContext.valid m hm).speed_mem
  · change Real.sin ((Real.pi • chart .ii m) 0) ∈ CoreIIReturnContext.context.sine 0
    exact CoreIIReturnContext.sine_mem m hm 0
  · change Real.sin ((Real.pi • chart .ii m) 1) ∈ CoreIIReturnContext.context.sine 1
    exact CoreIIReturnContext.sine_mem m hm 1
  · change Real.sin ((Real.pi • chart .ii m) 2) ∈ CoreIIReturnContext.context.sine 2
    exact CoreIIReturnContext.sine_mem m hm 2
  · change Real.cos ((Real.pi • chart .ii m) 0) ∈ CoreIIReturnContext.context.cosine 0
    exact CoreIIReturnContext.cosine_mem m hm 0
  · change Real.cos ((Real.pi • chart .ii m) 1) ∈ CoreIIReturnContext.context.cosine 1
    exact CoreIIReturnContext.cosine_mem m hm 1
  · change Real.cos ((Real.pi • chart .ii m) 2) ∈ CoreIIReturnContext.context.cosine 2
    exact CoreIIReturnContext.cosine_mem m hm 2
  · change errorH m T 0 0 ∈ symmetric (hRadius 0)
    exact symmetric_mem (errorH_le m hm T hT 0 0)
  · change errorH m T 0 1 ∈ symmetric (hRadius 0)
    exact symmetric_mem (errorH_le m hm T hT 0 1)
  · change errorH m T 0 2 ∈ symmetric (hRadius 0)
    exact symmetric_mem (errorH_le m hm T hT 0 2)
  · change errorH m T 1 0 ∈ symmetric (hRadius 1)
    exact symmetric_mem (errorH_le m hm T hT 1 0)
  · change errorH m T 1 1 ∈ symmetric (hRadius 1)
    exact symmetric_mem (errorH_le m hm T hT 1 1)
  · change errorH m T 1 2 ∈ symmetric (hRadius 1)
    exact symmetric_mem (errorH_le m hm T hT 1 2)
  · change errorH m T 2 0 ∈ symmetric (hRadius 2)
    exact symmetric_mem (errorH_le m hm T hT 2 0)
  · change errorH m T 2 1 ∈ symmetric (hRadius 2)
    exact symmetric_mem (errorH_le m hm T hT 2 1)
  · change errorH m T 2 2 ∈ symmetric (hRadius 2)
    exact symmetric_mem (errorH_le m hm T hT 2 2)
  · change projectedErrorH m T 0 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 0)
    exact symmetric_mem (projectedErrorH_le m hm T hT 0 0)
  · change projectedErrorH m T 0 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 0)
    exact symmetric_mem (projectedErrorH_le m hm T hT 0 1)
  · change projectedErrorH m T 1 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 1)
    exact symmetric_mem (projectedErrorH_le m hm T hT 1 0)
  · change projectedErrorH m T 1 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 1)
    exact symmetric_mem (projectedErrorH_le m hm T hT 1 1)
  · change projectedErrorH m T 2 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*hRadius 2)
    exact symmetric_mem (projectedErrorH_le m hm T hT 2 0)
  · change projectedErrorH m T 2 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*hRadius 2)
    exact symmetric_mem (projectedErrorH_le m hm T hT 2 1)
  · change projectedErrorK m T 0 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 0)
    exact symmetric_mem (projectedErrorK_le m hm T hT 0 0)
  · change projectedErrorK m T 0 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 0)
    exact symmetric_mem (projectedErrorK_le m hm T hT 0 1)
  · change projectedErrorK m T 1 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 1)
    exact symmetric_mem (projectedErrorK_le m hm T hT 1 0)
  · change projectedErrorK m T 1 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 1)
    exact symmetric_mem (projectedErrorK_le m hm T hT 1 1)
  · change projectedErrorK m T 2 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 2)
    exact symmetric_mem (projectedErrorK_le m hm T hT 2 0)
  · change projectedErrorK m T 2 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 2)
    exact symmetric_mem (projectedErrorK_le m hm T hT 2 1)
  · change projectedErrorK m T 3 0 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 0)*kRadius 3)
    exact symmetric_mem (projectedErrorK_le m hm T hT 3 0)
  · change projectedErrorK m T 3 1 ∈ symmetric (KAMCoreIIFrameTrace.coefficientMagnitude (CoreIIReturnContext.context.rows 1)*kRadius 3)
    exact symmetric_mem (projectedErrorK_le m hm T hT 3 1)
  · change N.rawColumn 0 0 ∈ SelectedNumerator.P.A 0 0
    exact hA 0 0
  · change N.rawColumn 0 1 ∈ SelectedNumerator.P.A 0 1
    exact hA 0 1
  · change N.rawColumn 1 0 ∈ SelectedNumerator.P.A 1 0
    exact hA 1 0
  · change N.rawColumn 1 1 ∈ SelectedNumerator.P.A 1 1
    exact hA 1 1
  · change FluxDensityBounds.values .ii m 0 ∈ CompactFlux.boxes 0
    exact CompactFlux.values_mem hm 0
  · change FluxDensityBounds.values .ii m 1 ∈ CompactFlux.boxes 1
    exact CompactFlux.values_mem hm 1
  · change FluxDensityBounds.values .ii m 2 ∈ CompactFlux.boxes 2
    exact CompactFlux.values_mem hm 2
  · change FluxDensityBounds.values .ii m 3 ∈ CompactFlux.boxes 3
    exact CompactFlux.values_mem hm 3
  · change FluxDensityBounds.values .ii m 4 ∈ CompactFlux.boxes 4
    exact CompactFlux.values_mem hm 4
  · change FluxDensityBounds.values .ii m 5 ∈ CompactFlux.boxes 5
    exact CompactFlux.values_mem hm 5
  · change z.re ∈ SelectedNumerator.Z.re
    exact hz.1
  · change z.im ∈ SelectedNumerator.Z.im
    exact hz.2

theorem input_bounds {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hm : m ∈ recordedFixedBox .ii)
    (hT : T ∈ Set.Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000))
    (hA : ∀ j, FluxJetBounds.Mem (N.rawColumn j) (SelectedNumerator.P.A j))
    (z : ℂ) (hz : z ∈ SelectedNumerator.Z) (c : Coordinates m) : InputBounds (actualInput N z c) := by
  intro i
  have h := RationalInterval.mem_of_included (original_included i) (original_mem N hm hT hA z hz c i)
  change ((seedCenter i-seedRadius i : ℚ) : ℝ) ≤ actualInput N z c i ∧
    actualInput N z c i ≤ ((seedCenter i+seedRadius i : ℚ) : ℝ) at h
  rw [Rat.cast_sub,Rat.cast_add] at h
  exact abs_le.mpr ⟨by linarith [h.1],by linarith [h.2]⟩
end ABCFlow.KAM.CoreIIAffineInputs
