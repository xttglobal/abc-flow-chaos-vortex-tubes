/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState84
import ABCFlow.N0ReturnData.Q3TangentState83
import ABCFlow.N0ReturnTrace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(84238526825413 : ℚ) / 1152921504606846976, (6225152207907 : ℚ) / 72057594037927936⟩, ⟨(-336151430538523 : ℚ) / 1152921504606846976, (-150150036451577 : ℚ) / 576460752303423488⟩, ⟨(-191203328221519 : ℚ) / 576460752303423488, (-169768556490395 : ℚ) / 576460752303423488⟩], ![⟨(905029776303 : ℚ) / 4503599627370496, (148611339406463 : ℚ) / 576460752303423488⟩, ⟨(-1334557166385711 : ℚ) / 1152921504606846976, (-75791602467673 : ℚ) / 72057594037927936⟩, ⟨(-152042894271615 : ℚ) / 144115188075855872, (-522309064826229 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.N0ReturnTrace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
