/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState69
import ABCFlow.Leg4Data.Q2TangentState68
import ABCFlow.Leg4Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(455107570838293 : ℚ) / 1152921504606846976, (64084003723733 : ℚ) / 144115188075855872⟩, ⟨(-248409533107251 : ℚ) / 576460752303423488, (-221201873454627 : ℚ) / 576460752303423488⟩, ⟨(284368786501353 : ℚ) / 1152921504606846976, (86755220618285 : ℚ) / 288230376151711744⟩], ![⟨(2343601772442919 : ℚ) / 1152921504606846976, (671947914010895 : ℚ) / 288230376151711744⟩, ⟨(-2935872432130945 : ℚ) / 1152921504606846976, (-1297084260688607 : ℚ) / 576460752303423488⟩, ⟨(1872123042843717 : ℚ) / 1152921504606846976, (1102364009056903 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg4Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
