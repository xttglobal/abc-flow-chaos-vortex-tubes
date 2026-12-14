/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState131
import ABCFlow.Leg6Data.Q3TangentState130
import ABCFlow.Leg6Trace.Q3Step130

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step130 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step130
  inputBox := box130
  outputBox := box131
  tubeBox := ![![⟨(-305140309590325 : ℚ) / 576460752303423488, (-532729582596539 : ℚ) / 1152921504606846976⟩, ⟨(249090617741501 : ℚ) / 576460752303423488, (569895845917143 : ℚ) / 1152921504606846976⟩, ⟨(-277930680900683 : ℚ) / 1152921504606846976, (-187111771365197 : ℚ) / 1152921504606846976⟩], ![⟨(2021092562326733 : ℚ) / 1152921504606846976, (1208687313789227 : ℚ) / 576460752303423488⟩, ⟨(-354780055148973 : ℚ) / 144115188075855872, (-2441581645102077 : ℚ) / 1152921504606846976⟩, ⟨(373667940569361 : ℚ) / 288230376151711744, (1877486550795489 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step130_accepted : step130.check = true := by
  apply step130.check_of_parts ABCFlow.Leg6Trace.Q3.step130_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
