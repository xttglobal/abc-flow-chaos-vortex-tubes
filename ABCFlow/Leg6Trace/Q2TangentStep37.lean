/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState38
import ABCFlow.Leg6Data.Q2TangentState37
import ABCFlow.Leg6Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(15781805985187 : ℚ) / 1152921504606846976, (16414822551683 : ℚ) / 1152921504606846976⟩, ⟨(-7738061676665 : ℚ) / 288230376151711744, (-14363292587253 : ℚ) / 576460752303423488⟩, ⟨(-1044692732469 : ℚ) / 288230376151711744, (-696366622899 : ℚ) / 576460752303423488⟩], ![⟨(28343416576577 : ℚ) / 1152921504606846976, (18126772839111 : ℚ) / 288230376151711744⟩, ⟨(531301259707527 : ℚ) / 1152921504606846976, (315917126855309 : ℚ) / 576460752303423488⟩, ⟨(835014939864133 : ℚ) / 1152921504606846976, (229702122159249 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg6Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
