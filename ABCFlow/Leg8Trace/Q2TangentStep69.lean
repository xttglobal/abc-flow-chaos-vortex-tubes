/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState70
import ABCFlow.Leg8Data.Q2TangentState69
import ABCFlow.Leg8Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(384644159168653 : ℚ) / 1152921504606846976, (441625999170817 : ℚ) / 1152921504606846976⟩, ⟨(-53467997836641 : ℚ) / 144115188075855872, (-11673838600925 : ℚ) / 36028797018963968⟩, ⟨(167212615240803 : ℚ) / 1152921504606846976, (232012393993823 : ℚ) / 1152921504606846976⟩], ![⟨(900800662592113 : ℚ) / 576460752303423488, (2124846295737687 : ℚ) / 1152921504606846976⟩, ⟨(-1195620183044959 : ℚ) / 576460752303423488, (-2066279815909281 : ℚ) / 1152921504606846976⟩, ⟨(1247793914237823 : ℚ) / 1152921504606846976, (1571537903340761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg8Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
