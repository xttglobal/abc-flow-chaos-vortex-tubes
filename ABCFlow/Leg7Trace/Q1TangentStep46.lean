/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState47
import ABCFlow.Leg7Data.Q1TangentState46
import ABCFlow.Leg7Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(91959643852203 : ℚ) / 1152921504606846976, (107734911319303 : ℚ) / 1152921504606846976⟩, ⟨(-73759212947813 : ℚ) / 1152921504606846976, (-61299305951583 : ℚ) / 1152921504606846976⟩, ⟨(63532799732983 : ℚ) / 1152921504606846976, (2345774177403 : ℚ) / 36028797018963968⟩], ![⟨(57706468448565 : ℚ) / 144115188075855872, (273572789650899 : ℚ) / 576460752303423488⟩, ⟨(-508435683872983 : ℚ) / 576460752303423488, (-972673351680971 : ℚ) / 1152921504606846976⟩, ⟨(-65823880606175 : ℚ) / 288230376151711744, (-41662925621735 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg7Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
