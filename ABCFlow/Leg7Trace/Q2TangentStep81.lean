/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState82
import ABCFlow.Leg7Data.Q2TangentState81
import ABCFlow.Leg7Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(141751759149731 : ℚ) / 1152921504606846976, (156106105911709 : ℚ) / 1152921504606846976⟩, ⟨(-282042940240163 : ℚ) / 1152921504606846976, (-262335676355975 : ℚ) / 1152921504606846976⟩, ⟨(-297305864930053 : ℚ) / 1152921504606846976, (-32229570116477 : ℚ) / 144115188075855872⟩], ![⟨(225656432967611 : ℚ) / 576460752303423488, (66264536056947 : ℚ) / 144115188075855872⟩, ⟨(-595089549642185 : ℚ) / 576460752303423488, (-569343920259599 : ℚ) / 576460752303423488⟩, ⟨(-414896001637027 : ℚ) / 576460752303423488, (-83259049597809 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg7Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
