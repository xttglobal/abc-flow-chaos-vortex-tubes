/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState42
import ABCFlow.N0ReturnData.Q3TangentState41
import ABCFlow.N0ReturnTrace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(44180507371507 : ℚ) / 1152921504606846976, (51564933419299 : ℚ) / 1152921504606846976⟩, ⟨(-15654217781001 : ℚ) / 576460752303423488, (-25891148078671 : ℚ) / 1152921504606846976⟩, ⟨(30197175246007 : ℚ) / 1152921504606846976, (35290486514955 : ℚ) / 1152921504606846976⟩], ![⟨(215455844129865 : ℚ) / 1152921504606846976, (256627611669593 : ℚ) / 1152921504606846976⟩, ⟨(-826211055430073 : ℚ) / 1152921504606846976, (-815672341423385 : ℚ) / 1152921504606846976⟩, ⟨(-245112565825357 : ℚ) / 576460752303423488, (-218726484077571 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.N0ReturnTrace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
