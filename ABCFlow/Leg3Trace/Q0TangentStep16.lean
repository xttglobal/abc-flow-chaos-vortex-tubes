/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState17
import ABCFlow.Leg3Data.Q0TangentState16
import ABCFlow.Leg3Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(311976322721 : ℚ) / 288230376151711744, (725766297867 : ℚ) / 576460752303423488⟩, ⟨(-119022943293 : ℚ) / 288230376151711744, (-384560972809 : ℚ) / 1152921504606846976⟩, ⟨(101901491515 : ℚ) / 72057594037927936, (1767956351783 : ℚ) / 1152921504606846976⟩], ![⟨(-64352167083617 : ℚ) / 576460752303423488, (-55463864714133 : ℚ) / 576460752303423488⟩, ⟨(-431212724716301 : ℚ) / 1152921504606846976, (-101033451945411 : ℚ) / 288230376151711744⟩, ⟨(-199091774149965 : ℚ) / 576460752303423488, (-370686967441547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg3Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
