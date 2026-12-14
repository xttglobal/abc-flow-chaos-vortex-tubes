/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState35
import ABCFlow.Leg4Data.Q1TangentState34
import ABCFlow.Leg4Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(6386209176719 : ℚ) / 576460752303423488, (3687632681041 : ℚ) / 288230376151711744⟩, ⟨(-3245564037863 : ℚ) / 576460752303423488, (-1315345157229 : ℚ) / 288230376151711744⟩, ⟨(4659906272177 : ℚ) / 576460752303423488, (10578812645047 : ℚ) / 1152921504606846976⟩], ![⟨(40566483941653 : ℚ) / 1152921504606846976, (52480690319369 : ℚ) / 1152921504606846976⟩, ⟨(-392638709896245 : ℚ) / 576460752303423488, (-778969754626851 : ℚ) / 1152921504606846976⟩, ⟨(-86550876121467 : ℚ) / 144115188075855872, (-85290922594467 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg4Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
