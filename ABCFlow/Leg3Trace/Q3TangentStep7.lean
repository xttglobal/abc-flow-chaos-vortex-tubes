/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState8
import ABCFlow.Leg3Data.Q3TangentState7
import ABCFlow.Leg3Trace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-317404743915 : ℚ) / 1152921504606846976, (-85705886883 : ℚ) / 576460752303423488⟩, ⟨(-804580701793 : ℚ) / 576460752303423488, (-1491581147575 : ℚ) / 1152921504606846976⟩, ⟨(518185252903 : ℚ) / 576460752303423488, (556028340387 : ℚ) / 576460752303423488⟩], ![⟨(-333433349892497 : ℚ) / 1152921504606846976, (-310902401872803 : ℚ) / 1152921504606846976⟩, ⟨(-89273240108841 : ℚ) / 576460752303423488, (-17284389705939 : ℚ) / 144115188075855872⟩, ⟨(-73284872045419 : ℚ) / 576460752303423488, (-29946315313709 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg3Trace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
