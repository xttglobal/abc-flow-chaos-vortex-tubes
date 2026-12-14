/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState17
import ABCFlow.N0ReturnData.Q3TangentState16
import ABCFlow.N0ReturnTrace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1440511454901 : ℚ) / 1152921504606846976, (1675454617553 : ℚ) / 1152921504606846976⟩, ⟨(-549742905137 : ℚ) / 1152921504606846976, (-444032562225 : ℚ) / 1152921504606846976⟩, ⟨(470512910379 : ℚ) / 288230376151711744, (2040741575987 : ℚ) / 1152921504606846976⟩], ![⟨(-128495682132831 : ℚ) / 1152921504606846976, (-55348193010283 : ℚ) / 576460752303423488⟩, ⟨(-431413254119601 : ℚ) / 1152921504606846976, (-202146138891545 : ℚ) / 576460752303423488⟩, ⟨(-199150200192341 : ℚ) / 576460752303423488, (-370794808365335 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.N0ReturnTrace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
