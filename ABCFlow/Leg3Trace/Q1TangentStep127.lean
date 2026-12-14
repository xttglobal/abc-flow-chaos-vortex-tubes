/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState128
import ABCFlow.Leg3Data.Q1TangentState127
import ABCFlow.Leg3Trace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(265891770583673 : ℚ) / 576460752303423488, (272101193322173 : ℚ) / 576460752303423488⟩, ⟨(206082272192575 : ℚ) / 576460752303423488, (211492295030019 : ℚ) / 576460752303423488⟩, ⟨(-610855484796249 : ℚ) / 1152921504606846976, (-298857603025703 : ℚ) / 576460752303423488⟩], ![⟨(652579072538451 : ℚ) / 288230376151711744, (2701625681202443 : ℚ) / 1152921504606846976⟩, ⟨(2122041342726969 : ℚ) / 1152921504606846976, (2199918420943091 : ℚ) / 1152921504606846976⟩, ⟨(-3047697432049241 : ℚ) / 1152921504606846976, (-737333403260105 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg3Trace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
