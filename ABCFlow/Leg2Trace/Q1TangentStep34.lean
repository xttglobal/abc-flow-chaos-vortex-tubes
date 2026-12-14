/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState35
import ABCFlow.Leg2Data.Q1TangentState34
import ABCFlow.Leg2Trace.Q1Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(3641831796615 : ℚ) / 288230376151711744, (16822088795283 : ℚ) / 1152921504606846976⟩, ⟨(-3699344877139 : ℚ) / 576460752303423488, (-2997271268135 : ℚ) / 576460752303423488⟩, ⟨(2656846414245 : ℚ) / 288230376151711744, (12057971606381 : ℚ) / 1152921504606846976⟩], ![⟨(27578137116575 : ℚ) / 576460752303423488, (69502971824713 : ℚ) / 1152921504606846976⟩, ⟨(-794569702312953 : ℚ) / 1152921504606846976, (-98351554934825 : ℚ) / 144115188075855872⟩, ⟨(-341057130131687 : ℚ) / 576460752303423488, (-670402099970435 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg2Trace.Q1.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
