/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState102
import ABCFlow.Leg8Data.Q0TangentState101
import ABCFlow.Leg8Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-110540027688441 : ℚ) / 576460752303423488, (-23765467518215 : ℚ) / 144115188075855872⟩, ⟨(-527496611804925 : ℚ) / 576460752303423488, (-945489683264759 : ℚ) / 1152921504606846976⟩, ⟨(-563371511555727 : ℚ) / 576460752303423488, (-31766338744683 : ℚ) / 36028797018963968⟩], ![⟨(-648737512964709 : ℚ) / 1152921504606846976, (-531442418606657 : ℚ) / 1152921504606846976⟩, ⟨(-3570757515927599 : ℚ) / 1152921504606846976, (-3185323415864659 : ℚ) / 1152921504606846976⟩, ⟨(-3699198487962443 : ℚ) / 1152921504606846976, (-829126419483471 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg8Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
