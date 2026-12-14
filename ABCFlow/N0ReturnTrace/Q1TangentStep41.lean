/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState42
import ABCFlow.N0ReturnData.Q1TangentState41
import ABCFlow.N0ReturnTrace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(22110381447185 : ℚ) / 576460752303423488, (25806459992355 : ℚ) / 576460752303423488⟩, ⟨(-15676032880485 : ℚ) / 576460752303423488, (-6481821693427 : ℚ) / 288230376151711744⟩, ⟨(30228453995943 : ℚ) / 1152921504606846976, (35328470975651 : ℚ) / 1152921504606846976⟩], ![⟨(214458775027029 : ℚ) / 1152921504606846976, (63867969462335 : ℚ) / 288230376151711744⟩, ⟨(-824329152548045 : ℚ) / 1152921504606846976, (-203473653574165 : ℚ) / 288230376151711744⟩, ⟨(-122389191209409 : ℚ) / 288230376151711744, (-436884321547571 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.N0ReturnTrace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
