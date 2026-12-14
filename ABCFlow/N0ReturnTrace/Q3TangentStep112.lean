/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState113
import ABCFlow.N0ReturnData.Q3TangentState112
import ABCFlow.N0ReturnTrace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(25459124357781 : ℚ) / 576460752303423488, (8633825723273 : ℚ) / 144115188075855872⟩, ⟨(-236561617698427 : ℚ) / 1152921504606846976, (-194043591789509 : ℚ) / 1152921504606846976⟩, ⟨(-323604873612145 : ℚ) / 1152921504606846976, (-293837152480139 : ℚ) / 1152921504606846976⟩], ![⟨(18506457883601 : ℚ) / 72057594037927936, (183522780889869 : ℚ) / 576460752303423488⟩, ⟨(-847520934333413 : ℚ) / 1152921504606846976, (-42273159450345 : ℚ) / 72057594037927936⟩, ⟨(-1191015633919723 : ℚ) / 1152921504606846976, (-1086877694685285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.N0ReturnTrace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
