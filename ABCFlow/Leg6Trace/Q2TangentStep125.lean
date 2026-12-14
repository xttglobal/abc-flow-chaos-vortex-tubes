/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState126
import ABCFlow.Leg6Data.Q2TangentState125
import ABCFlow.Leg6Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(-484618599475013 : ℚ) / 576460752303423488, (-900353601655603 : ℚ) / 1152921504606846976⟩, ⟨(415619723452091 : ℚ) / 576460752303423488, (444607280953511 : ℚ) / 576460752303423488⟩, ⟨(-689147293434593 : ℚ) / 1152921504606846976, (-613716106499951 : ℚ) / 1152921504606846976⟩], ![⟨(60103727048533 : ℚ) / 18014398509481984, (4210491751729339 : ℚ) / 1152921504606846976⟩, ⟨(-4571938311598799 : ℚ) / 1152921504606846976, (-2119502700750303 : ℚ) / 576460752303423488⟩, ⟨(1615070160088639 : ℚ) / 576460752303423488, (3530913418251999 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg6Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
