/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState190
import ABCFlow.Leg6Data.Q1TangentState189
import ABCFlow.Leg6Trace.Q1Step189

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step189 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step189
  inputBox := box189
  outputBox := box190
  tubeBox := ![![⟨(-114496192584655 : ℚ) / 144115188075855872, (-862384626764599 : ℚ) / 1152921504606846976⟩, ⟨(-352936333253357 : ℚ) / 576460752303423488, (-660694863151103 : ℚ) / 1152921504606846976⟩, ⟨(950308674574129 : ℚ) / 1152921504606846976, (1009089326396635 : ℚ) / 1152921504606846976⟩], ![⟨(2718208940421817 : ℚ) / 1152921504606846976, (5840826701111 : ℚ) / 2251799813685248⟩, ⟨(1093575809552171 : ℚ) / 576460752303423488, (603640891355403 : ℚ) / 288230376151711744⟩, ⟨(-1633119486982109 : ℚ) / 576460752303423488, (-741453560790619 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step189_accepted : step189.check = true := by
  apply step189.check_of_parts ABCFlow.Leg6Trace.Q1.step189_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
