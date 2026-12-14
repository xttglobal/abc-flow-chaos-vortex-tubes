/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState103
import ABCFlow.N0ReturnData.Q0TangentState102
import ABCFlow.N0ReturnTrace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-44176040592983 : ℚ) / 288230376151711744, (-146129676536285 : ℚ) / 1152921504606846976⟩, ⟨(-878581276450491 : ℚ) / 1152921504606846976, (-777616943950455 : ℚ) / 1152921504606846976⟩, ⟨(-944705042691537 : ℚ) / 1152921504606846976, (-841796901034163 : ℚ) / 1152921504606846976⟩], ![⟨(-529469954121077 : ℚ) / 1152921504606846976, (-410136908472745 : ℚ) / 1152921504606846976⟩, ⟨(-3163885771655679 : ℚ) / 1152921504606846976, (-2788282602824549 : ℚ) / 1152921504606846976⟩, ⟨(-823985942176657 : ℚ) / 288230376151711744, (-2919053335697211 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.N0ReturnTrace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
