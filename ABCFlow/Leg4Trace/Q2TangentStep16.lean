/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState17
import ABCFlow.Leg4Data.Q2TangentState16
import ABCFlow.Leg4Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(586393604669 : ℚ) / 576460752303423488, (1364453213847 : ℚ) / 1152921504606846976⟩, ⟨(-226095706983 : ℚ) / 576460752303423488, (-366481216831 : ℚ) / 1152921504606846976⟩, ⟨(1528734723543 : ℚ) / 1152921504606846976, (1657844031017 : ℚ) / 1152921504606846976⟩], ![⟨(-129622683865579 : ℚ) / 1152921504606846976, (-112000555874149 : ℚ) / 1152921504606846976⟩, ⟨(-431109480017293 : ℚ) / 1152921504606846976, (-100989286265259 : ℚ) / 288230376151711744⟩, ⟨(-399752142627141 : ℚ) / 1152921504606846976, (-372143349428165 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg4Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
