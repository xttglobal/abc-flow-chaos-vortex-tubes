/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState137
import ABCFlow.Leg6Data.Q2TangentState136
import ABCFlow.Leg6Trace.Q2Step136

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step136 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step136
  inputBox := box136
  outputBox := box137
  tubeBox := ![![⟨(-162363696680857 : ℚ) / 576460752303423488, (-291703225612253 : ℚ) / 1152921504606846976⟩, ⟨(40515495805193 : ℚ) / 144115188075855872, (342352921601507 : ℚ) / 1152921504606846976⟩, ⟨(136227990925285 : ℚ) / 1152921504606846976, (195008544103053 : ℚ) / 1152921504606846976⟩], ![⟨(799919784823933 : ℚ) / 1152921504606846976, (974127744173835 : ℚ) / 1152921504606846976⟩, ⟨(-727642316758209 : ℚ) / 576460752303423488, (-1305781003273441 : ℚ) / 1152921504606846976⟩, ⟨(401851997151 : ℚ) / 18014398509481984, (246837434020451 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step136_accepted : step136.check = true := by
  apply step136.check_of_parts ABCFlow.Leg6Trace.Q2.step136_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
