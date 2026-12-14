/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState118
import ABCFlow.N0ReturnData.Q0TangentState117
import ABCFlow.N0ReturnTrace.Q0Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(35297731462897 : ℚ) / 288230376151711744, (169006673158025 : ℚ) / 1152921504606846976⟩, ⟨(-56475413024903 : ℚ) / 1152921504606846976, (-3868380132457 : ℚ) / 288230376151711744⟩, ⟨(-289140459444163 : ℚ) / 1152921504606846976, (-137547589088051 : ℚ) / 576460752303423488⟩], ![⟨(639543661530309 : ℚ) / 1152921504606846976, (382221242014111 : ℚ) / 576460752303423488⟩, ⟨(-121716747198011 : ℚ) / 1152921504606846976, (28265212631551 : ℚ) / 576460752303423488⟩, ⟨(-1169549453507959 : ℚ) / 1152921504606846976, (-540290457837749 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.N0ReturnTrace.Q0.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
