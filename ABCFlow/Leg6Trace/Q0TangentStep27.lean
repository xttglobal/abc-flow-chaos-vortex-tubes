/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState28
import ABCFlow.Leg6Data.Q0TangentState27
import ABCFlow.Leg6Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(-5079864020487 : ℚ) / 1152921504606846976, (-16506653099 : ℚ) / 9007199254740992⟩, ⟨(-2564832646887 : ℚ) / 72057594037927936, (-19463242116087 : ℚ) / 576460752303423488⟩, ⟨(-18712379335441 : ℚ) / 1152921504606846976, (-4166307527327 : ℚ) / 288230376151711744⟩], ![⟨(-155782405361865 : ℚ) / 576460752303423488, (-303428366376771 : ℚ) / 1152921504606846976⟩, ⟨(975490599233357 : ℚ) / 1152921504606846976, (1067520202235611 : ℚ) / 1152921504606846976⟩, ⟨(298541387272031 : ℚ) / 288230376151711744, (1291414780676999 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg6Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
