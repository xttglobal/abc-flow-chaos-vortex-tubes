/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState101
import ABCFlow.Leg6Data.Q0TangentState100
import ABCFlow.Leg6Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-58219373404049 : ℚ) / 1152921504606846976, (-50153891733725 : ℚ) / 1152921504606846976⟩, ⟨(-33569281685029 : ℚ) / 1152921504606846976, (-13118218194205 : ℚ) / 576460752303423488⟩, ⟨(-47742842878891 : ℚ) / 576460752303423488, (-45896082869549 : ℚ) / 576460752303423488⟩], ![⟨(184022142859 : ℚ) / 1125899906842624, (224225883356257 : ℚ) / 1152921504606846976⟩, ⟨(-135376566782775 : ℚ) / 144115188075855872, (-1077569388595977 : ℚ) / 1152921504606846976⟩, ⟨(-407555364505517 : ℚ) / 576460752303423488, (-764618884660307 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg6Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
