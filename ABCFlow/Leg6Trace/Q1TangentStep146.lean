/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState147
import ABCFlow.Leg6Data.Q1TangentState146
import ABCFlow.Leg6Trace.Q1Step146

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step146 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step146
  inputBox := box146
  outputBox := box147
  tubeBox := ![![⟨(-105563152639871 : ℚ) / 1152921504606846976, (-71587113893937 : ℚ) / 1152921504606846976⟩, ⟨(634540001324855 : ℚ) / 1152921504606846976, (181458031793205 : ℚ) / 288230376151711744⟩, ⟨(364707016931071 : ℚ) / 576460752303423488, (410943922877951 : ℚ) / 576460752303423488⟩], ![⟨(-1110491074933 : ℚ) / 576460752303423488, (45202240594495 : ℚ) / 576460752303423488⟩, ⟨(-1972329107545399 : ℚ) / 1152921504606846976, (-1734366755180103 : ℚ) / 1152921504606846976⟩, ⟨(-441821218147555 : ℚ) / 288230376151711744, (-1498414727901397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step146_accepted : step146.check = true := by
  apply step146.check_of_parts ABCFlow.Leg6Trace.Q1.step146_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
