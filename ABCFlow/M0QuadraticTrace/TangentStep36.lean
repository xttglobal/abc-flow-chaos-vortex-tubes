/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState37
import ABCFlow.M0QuadraticData.TangentState36
import ABCFlow.M0QuadraticTrace.Step36

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step36 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(-20909143724211 : ℚ) / 1152921504606846976, (-9003284839371 : ℚ) / 576460752303423488⟩, ⟨(8395171973385 : ℚ) / 1152921504606846976, (5133978459151 : ℚ) / 576460752303423488⟩, ⟨(-7390434707549 : ℚ) / 576460752303423488, (-6418783760013 : ℚ) / 576460752303423488⟩], ![⟨(6486553009845 : ℚ) / 72057594037927936, (14932925229327 : ℚ) / 144115188075855872⟩, ⟨(663255536022023 : ℚ) / 1152921504606846976, (344016928668929 : ℚ) / 576460752303423488⟩, ⟨(49219363466603 : ℚ) / 72057594037927936, (792078353689635 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts M0QuadraticTrace.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
