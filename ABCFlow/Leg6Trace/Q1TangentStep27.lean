/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState28
import ABCFlow.Leg6Data.Q1TangentState27
import ABCFlow.Leg6Trace.Q1Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(-5073087530189 : ℚ) / 1152921504606846976, (-1053092854221 : ℚ) / 576460752303423488⟩, ⟨(-20518998199197 : ℚ) / 576460752303423488, (-38927790402457 : ℚ) / 1152921504606846976⟩, ⟨(-18715263655817 : ℚ) / 1152921504606846976, (-16668884393469 : ℚ) / 1152921504606846976⟩], ![⟨(-155703362610621 : ℚ) / 576460752303423488, (-151649106894607 : ℚ) / 576460752303423488⟩, ⟨(243848789522435 : ℚ) / 288230376151711744, (1067372585517929 : ℚ) / 1152921504606846976⟩, ⟨(298503018486415 : ℚ) / 288230376151711744, (1291202048140109 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg6Trace.Q1.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
