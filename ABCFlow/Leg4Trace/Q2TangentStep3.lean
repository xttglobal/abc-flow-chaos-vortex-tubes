/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState4
import ABCFlow.Leg4Data.Q2TangentState3
import ABCFlow.Leg4Trace.Q2Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-152987925083 : ℚ) / 288230376151711744, (-568887385267 : ℚ) / 1152921504606846976⟩, ⟨(-1655116826643 : ℚ) / 1152921504606846976, (-1596789624759 : ℚ) / 1152921504606846976⟩, ⟨(530870829749 : ℚ) / 1152921504606846976, (702771862731 : ℚ) / 1152921504606846976⟩], ![⟨(-188583238020603 : ℚ) / 576460752303423488, (-186545340645999 : ℚ) / 576460752303423488⟩, ⟨(-9233707693007 : ℚ) / 1152921504606846976, (39372593195029 : ℚ) / 1152921504606846976⟩, ⟨(-55842950367669 : ℚ) / 1152921504606846976, (-9911490585561 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg4Trace.Q2.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
