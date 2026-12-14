/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState74
import ABCFlow.Leg2Data.Q1TangentState73
import ABCFlow.Leg2Trace.Q1Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(104766224511531 : ℚ) / 576460752303423488, (29735477845637 : ℚ) / 144115188075855872⟩, ⟨(-119771987710063 : ℚ) / 576460752303423488, (-215532312709005 : ℚ) / 1152921504606846976⟩, ⟨(-13757984283187 : ℚ) / 576460752303423488, (6621354283737 : ℚ) / 576460752303423488⟩], ![⟨(30690446613017 : ℚ) / 36028797018963968, (583818146913817 : ℚ) / 576460752303423488⟩, ⟨(-1438594599869597 : ℚ) / 1152921504606846976, (-1259000060277355 : ℚ) / 1152921504606846976⟩, ⟨(293804275157091 : ℚ) / 1152921504606846976, (514465954070807 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg2Trace.Q1.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
