/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState30
import ABCFlow.N0ReturnData.Q1TangentState29
import ABCFlow.N0ReturnTrace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(3928875868527 : ℚ) / 576460752303423488, (4493812124347 : ℚ) / 576460752303423488⟩, ⟨(-328267119413 : ℚ) / 144115188075855872, (-1029341091975 : ℚ) / 576460752303423488⟩, ⟨(6455604929513 : ℚ) / 1152921504606846976, (3594567383011 : ℚ) / 576460752303423488⟩], ![⟨(4241580139533 : ℚ) / 1152921504606846976, (6431426108291 : ℚ) / 576460752303423488⟩, ⟨(-374008690026587 : ℚ) / 576460752303423488, (-729204019098317 : ℚ) / 1152921504606846976⟩, ⟨(-341881869594059 : ℚ) / 576460752303423488, (-670105124548331 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.N0ReturnTrace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
