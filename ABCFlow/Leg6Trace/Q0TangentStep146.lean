/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState147
import ABCFlow.Leg6Data.Q0TangentState146
import ABCFlow.Leg6Trace.Q0Step146

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step146 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step146
  inputBox := box146
  outputBox := box147
  tubeBox := ![![⟨(-105204996505117 : ℚ) / 1152921504606846976, (-35602841974385 : ℚ) / 576460752303423488⟩, ⟨(317549525521241 : ℚ) / 576460752303423488, (726484686284073 : ℚ) / 1152921504606846976⟩, ⟨(364971335790857 : ℚ) / 576460752303423488, (25702307656225 : ℚ) / 36028797018963968⟩], ![⟨(-3376839304109 : ℚ) / 1152921504606846976, (44503364809287 : ℚ) / 576460752303423488⟩, ⟨(-1968846411291843 : ℚ) / 1152921504606846976, (-1731237733785389 : ℚ) / 1152921504606846976⟩, ⟨(-1763879536743547 : ℚ) / 1152921504606846976, (-1495540379762111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step146_accepted : step146.check = true := by
  apply step146.check_of_parts ABCFlow.Leg6Trace.Q0.step146_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
