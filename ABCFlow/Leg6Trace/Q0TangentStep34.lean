/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState35
import ABCFlow.Leg6Data.Q0TangentState34
import ABCFlow.Leg6Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(798044638263 : ℚ) / 72057594037927936, (7264040462419 : ℚ) / 576460752303423488⟩, ⟨(-18811190972759 : ℚ) / 576460752303423488, (-17642741939695 : ℚ) / 576460752303423488⟩, ⟨(-12568018131785 : ℚ) / 1152921504606846976, (-9658885069823 : ℚ) / 1152921504606846976⟩], ![⟨(-13844730209815 : ℚ) / 144115188075855872, (-29954115428567 : ℚ) / 576460752303423488⟩, ⟨(414021681524631 : ℚ) / 576460752303423488, (232471686600655 : ℚ) / 288230376151711744⟩, ⟨(1083460642211221 : ℚ) / 1152921504606846976, (586541136053403 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg6Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
