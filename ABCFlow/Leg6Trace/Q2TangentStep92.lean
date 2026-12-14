/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState93
import ABCFlow.Leg6Data.Q2TangentState92
import ABCFlow.Leg6Trace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-10228150298575 : ℚ) / 576460752303423488, (-18509716014447 : ℚ) / 1152921504606846976⟩, ⟨(-59622239054045 : ℚ) / 1152921504606846976, (-58460749619877 : ℚ) / 1152921504606846976⟩, ⟨(-75467424325985 : ℚ) / 1152921504606846976, (-72920402995539 : ℚ) / 1152921504606846976⟩], ![⟨(9623064565021 : ℚ) / 288230376151711744, (25620111220777 : ℚ) / 576460752303423488⟩, ⟨(-524943234354005 : ℚ) / 576460752303423488, (-1032111915617089 : ℚ) / 1152921504606846976⟩, ⟨(-474674970560801 : ℚ) / 576460752303423488, (-933523343213727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg6Trace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
