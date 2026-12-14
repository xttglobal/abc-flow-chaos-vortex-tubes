/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState115
import ABCFlow.Leg6Data.Q2TangentState114
import ABCFlow.Leg6Trace.Q2Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(-124276270444611 : ℚ) / 288230376151711744, (-427164901516591 : ℚ) / 1152921504606846976⟩, ⟨(152227144023259 : ℚ) / 576460752303423488, (369513017617845 : ℚ) / 1152921504606846976⟩, ⟨(-194188685816445 : ℚ) / 576460752303423488, (-168389919761949 : ℚ) / 576460752303423488⟩], ![⟨(1853784492614707 : ℚ) / 1152921504606846976, (2176289593937607 : ℚ) / 1152921504606846976⟩, ⟨(-301700065774707 : ℚ) / 144115188075855872, (-532821320876595 : ℚ) / 288230376151711744⟩, ⟨(1045342847842225 : ℚ) / 1152921504606846976, (1359020023493125 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg6Trace.Q2.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
