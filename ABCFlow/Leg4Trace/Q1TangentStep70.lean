/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState71
import ABCFlow.Leg4Data.Q1TangentState70
import ABCFlow.Leg4Trace.Q1Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(177344561158411 : ℚ) / 576460752303423488, (204017079748685 : ℚ) / 576460752303423488⟩, ⟨(-198993119751959 : ℚ) / 576460752303423488, (-347149650423503 : ℚ) / 1152921504606846976⟩, ⟨(5287987556303 : ℚ) / 36028797018963968, (114710449759033 : ℚ) / 576460752303423488⟩], ![⟨(875766120026511 : ℚ) / 576460752303423488, (1034218384666157 : ℚ) / 576460752303423488⟩, ⟨(-1158601561525415 : ℚ) / 576460752303423488, (-1998165004483699 : ℚ) / 1152921504606846976⟩, ⟨(635392689469231 : ℚ) / 576460752303423488, (1587798683507351 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg4Trace.Q1.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
