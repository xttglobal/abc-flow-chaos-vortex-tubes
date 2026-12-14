/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState23
import ABCFlow.Leg2Data.Q0TangentState22
import ABCFlow.Leg2Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(1496753746899 : ℚ) / 576460752303423488, (3390988488339 : ℚ) / 1152921504606846976⟩, ⟨(-420434998043 : ℚ) / 1152921504606846976, (-175072518529 : ℚ) / 576460752303423488⟩, ⟨(1495069569975 : ℚ) / 576460752303423488, (51428998979 : ℚ) / 18014398509481984⟩], ![⟨(-26459614525659 : ℚ) / 576460752303423488, (-21589115001685 : ℚ) / 576460752303423488⟩, ⟨(-297614489534953 : ℚ) / 576460752303423488, (-141947115978137 : ℚ) / 288230376151711744⟩, ⟨(-556950926063469 : ℚ) / 1152921504606846976, (-132705524469591 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg2Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
