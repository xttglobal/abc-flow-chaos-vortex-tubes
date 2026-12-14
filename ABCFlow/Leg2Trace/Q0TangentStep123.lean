/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState124
import ABCFlow.Leg2Data.Q0TangentState123
import ABCFlow.Leg2Trace.Q0Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(166128718243431 : ℚ) / 576460752303423488, (393800317496555 : ℚ) / 1152921504606846976⟩, ⟨(25340972068009 : ℚ) / 144115188075855872, (33429285688119 : ℚ) / 144115188075855872⟩, ⟨(-235319843006657 : ℚ) / 576460752303423488, (-410197829510155 : ℚ) / 1152921504606846976⟩], ![⟨(1550785499035115 : ℚ) / 1152921504606846976, (1858003341402263 : ℚ) / 1152921504606846976⟩, ⟨(522929697895707 : ℚ) / 576460752303423488, (170361970925161 : ℚ) / 144115188075855872⟩, ⟨(-68821849159287 : ℚ) / 36028797018963968, (-1882028721049035 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg2Trace.Q0.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
