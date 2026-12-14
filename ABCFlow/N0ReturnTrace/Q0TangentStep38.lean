/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState39
import ABCFlow.N0ReturnData.Q0TangentState38
import ABCFlow.N0ReturnTrace.Q0Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(28086556262667 : ℚ) / 1152921504606846976, (32650033005431 : ℚ) / 1152921504606846976⟩, ⟨(-17692923055159 : ℚ) / 1152921504606846976, (-14545074599347 : ℚ) / 1152921504606846976⟩, ⟨(9707637349373 : ℚ) / 576460752303423488, (22427589283673 : ℚ) / 1152921504606846976⟩], ![⟨(62703641400279 : ℚ) / 576460752303423488, (75468353471599 : ℚ) / 576460752303423488⟩, ⟨(-201102271009617 : ℚ) / 288230376151711744, (-400545365229519 : ℚ) / 576460752303423488⟩, ⟨(-151488174622069 : ℚ) / 288230376151711744, (-286368915827475 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.N0ReturnTrace.Q0.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
