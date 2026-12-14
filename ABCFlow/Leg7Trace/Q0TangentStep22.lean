/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState23
import ABCFlow.Leg7Data.Q0TangentState22
import ABCFlow.Leg7Trace.Q0Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3202018671091 : ℚ) / 1152921504606846976, (1810315725541 : ℚ) / 576460752303423488⟩, ⟨(-234661175771 : ℚ) / 576460752303423488, (-403173698069 : ℚ) / 1152921504606846976⟩, ⟨(1585901723833 : ℚ) / 576460752303423488, (1745311263659 : ℚ) / 576460752303423488⟩], ![⟨(-26370354851197 : ℚ) / 576460752303423488, (-21559119695785 : ℚ) / 576460752303423488⟩, ⟨(-154048400481099 : ℚ) / 288230376151711744, (-292864606820357 : ℚ) / 576460752303423488⟩, ⟨(-582854782595401 : ℚ) / 1152921504606846976, (-554081630507061 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg7Trace.Q0.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
