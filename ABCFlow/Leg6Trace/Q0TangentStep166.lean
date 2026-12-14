/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState167
import ABCFlow.Leg6Data.Q0TangentState166
import ABCFlow.Leg6Trace.Q0Step166

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step166 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step166
  inputBox := box166
  outputBox := box167
  tubeBox := ![![⟨(97582052531301 : ℚ) / 1152921504606846976, (144479708998675 : ℚ) / 1152921504606846976⟩, ⟨(210313471494659 : ℚ) / 288230376151711744, (982958331182907 : ℚ) / 1152921504606846976⟩, ⟨(114802323181235 : ℚ) / 144115188075855872, (1068056304478577 : ℚ) / 1152921504606846976⟩], ![⟨(-137457758946107 : ℚ) / 1152921504606846976, (-4169473467007 : ℚ) / 1152921504606846976⟩, ⟨(-2520608660938441 : ℚ) / 1152921504606846976, (-2133058784002463 : ℚ) / 1152921504606846976⟩, ⟨(-2525231139439213 : ℚ) / 1152921504606846976, (-2129072551497711 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step166_accepted : step166.check = true := by
  apply step166.check_of_parts ABCFlow.Leg6Trace.Q0.step166_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
