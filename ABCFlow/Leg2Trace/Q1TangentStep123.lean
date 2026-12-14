/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState124
import ABCFlow.Leg2Data.Q1TangentState123
import ABCFlow.Leg2Trace.Q1Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(332061072687823 : ℚ) / 1152921504606846976, (393613072652015 : ℚ) / 1152921504606846976⟩, ⟨(202371948061679 : ℚ) / 1152921504606846976, (133554455265687 : ℚ) / 576460752303423488⟩, ⟨(-235269737525821 : ℚ) / 576460752303423488, (-102521944353405 : ℚ) / 288230376151711744⟩], ![⟨(1554862137786113 : ℚ) / 1152921504606846976, (1863068432455197 : ℚ) / 1152921504606846976⟩, ⟨(130907040159069 : ℚ) / 144115188075855872, (682705144009429 : ℚ) / 576460752303423488⟩, ⟨(-2208758422987285 : ℚ) / 1152921504606846976, (-943737457712683 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg2Trace.Q1.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
