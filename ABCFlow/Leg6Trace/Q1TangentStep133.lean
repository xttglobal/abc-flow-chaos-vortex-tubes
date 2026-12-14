/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState134
import ABCFlow.Leg6Data.Q1TangentState133
import ABCFlow.Leg6Trace.Q1Step133

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step133 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step133
  inputBox := box133
  outputBox := box134
  tubeBox := ![![⟨(-54358329841689 : ℚ) / 144115188075855872, (-191010570541841 : ℚ) / 576460752303423488⟩, ⟨(185375331676829 : ℚ) / 576460752303423488, (103932642202153 : ℚ) / 288230376151711744⟩, ⟨(-47043949095545 : ℚ) / 1152921504606846976, (12794033779747 : ℚ) / 576460752303423488⟩], ![⟨(157183168397575 : ℚ) / 144115188075855872, (1530437958874253 : ℚ) / 1152921504606846976⟩, ⟨(-1956378016734671 : ℚ) / 1152921504606846976, (-843951907986811 : ℚ) / 576460752303423488⟩, ⟨(645774453901501 : ℚ) / 1152921504606846976, (117130655358665 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step133_accepted : step133.check = true := by
  apply step133.check_of_parts ABCFlow.Leg6Trace.Q1.step133_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
