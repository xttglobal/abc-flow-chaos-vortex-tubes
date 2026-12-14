/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState88
import ABCFlow.Leg4Data.Q1TangentState87
import ABCFlow.Leg4Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(42288635141277 : ℚ) / 1152921504606846976, (61362472427797 : ℚ) / 1152921504606846976⟩, ⟨(-441792735587593 : ℚ) / 1152921504606846976, (-194227061386147 : ℚ) / 576460752303423488⟩, ⟨(-246609414524367 : ℚ) / 576460752303423488, (-439129570481609 : ℚ) / 1152921504606846976⟩], ![⟨(78282196384705 : ℚ) / 1152921504606846976, (147843232109733 : ℚ) / 1152921504606846976⟩, ⟨(-100319338752259 : ℚ) / 72057594037927936, (-355259451692667 : ℚ) / 288230376151711744⟩, ⟨(-392233984025359 : ℚ) / 288230376151711744, (-682598085948759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg4Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
