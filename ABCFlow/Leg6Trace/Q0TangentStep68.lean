/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState69
import ABCFlow.Leg6Data.Q0TangentState68
import ABCFlow.Leg6Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(-59655336492889 : ℚ) / 576460752303423488, (-27504091505017 : ℚ) / 288230376151711744⟩, ⟨(-146096138524175 : ℚ) / 1152921504606846976, (-68009221422431 : ℚ) / 576460752303423488⟩, ⟨(87241403421627 : ℚ) / 1152921504606846976, (99601692324831 : ℚ) / 1152921504606846976⟩], ![⟨(-131083881165955 : ℚ) / 144115188075855872, (-961959534587109 : ℚ) / 1152921504606846976⟩, ⟨(-1499832707704071 : ℚ) / 1152921504606846976, (-1411402184259485 : ℚ) / 1152921504606846976⟩, ⟨(806967171433135 : ℚ) / 1152921504606846976, (944476503042063 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg6Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
