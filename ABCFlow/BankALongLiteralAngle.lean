/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAAcuteAngleBounds

/-! Literal long sample-angle degree bounds from explicit slope boxes.
The actual manifold slope enclosure is supplied by the separate trajectory
consumer; all rational and trigonometric comparisons are proved here. -/
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
noncomputable section
namespace ABCFlow.BankALongLiteralAngle
open BankAAcuteAngleBounds

def betaSlopes : RationalInterval :=
  ⟨26379411370973153/2500000000000000,105517645486564119/10000000000000000⟩
def alphaSlopes : RationalInterval :=
  ⟨52758822741946209/5000000000000000,13189705685820539/1250000000000000⟩
def lowerDegrees : ℚ := 15267296437268329/1000000000000000
def upperDegrees : ℚ := 3816824130867377/250000000000000
def lowerCosine : RationalInterval := TrigInterval.cos 24 (degreeArgument lowerDegrees)
def upperCosine : RationalInterval := TrigInterval.cos 24 (degreeArgument upperDegrees)

theorem exact_gates : Gates betaSlopes alphaSlopes lowerCosine upperCosine := by decide +kernel

theorem literal_long_degrees {p q : ℝ} (hp : p ∈ betaSlopes) (hq : q ∈ alphaSlopes) :
    slopeDegrees p q ∈ (⟨15267296437268329/1000000000000000,
      3816824130867377/250000000000000⟩ : RationalInterval) :=
  degrees_mem_of_trig_certificate 24 hp hq (by norm_num) (by norm_num) (by norm_num)
    (Ca := lowerCosine) (Cb := upperCosine)
    ⟨le_rfl,le_rfl⟩ ⟨le_rfl,le_rfl⟩ exact_gates

end ABCFlow.BankALongLiteralAngle

namespace ABCFlow.BankAShortLiteralAngle
open BankAAcuteAngleBounds

def slopes : RationalInterval :=
  ⟨142365251490587/125000000000000,455568804769879/400000000000000⟩
def lowerDegrees : ℚ := 15538346158406199/200000000000000
def upperDegrees : ℚ := 38845865396649849/500000000000000
def lowerCosine : RationalInterval := TrigInterval.cos 24 (degreeArgument lowerDegrees)
def upperCosine : RationalInterval := TrigInterval.cos 24 (degreeArgument upperDegrees)

theorem exact_gates : Gates slopes slopes lowerCosine upperCosine := by decide +kernel

theorem literal_short_degrees {p q : ℝ} (hp : p ∈ slopes) (hq : q ∈ slopes) :
    slopeDegrees p q ∈ (⟨15538346158406199/200000000000000,
      38845865396649849/500000000000000⟩ : RationalInterval) :=
  degrees_mem_of_trig_certificate 24 hp hq (by norm_num) (by norm_num) (by norm_num)
    (Ca := lowerCosine) (Cb := upperCosine)
    ⟨le_rfl,le_rfl⟩ ⟨le_rfl,le_rfl⟩ exact_gates

end ABCFlow.BankAShortLiteralAngle
