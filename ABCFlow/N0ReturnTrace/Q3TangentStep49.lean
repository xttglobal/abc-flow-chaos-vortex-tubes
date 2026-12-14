/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState50
import ABCFlow.N0ReturnData.Q3TangentState49
import ABCFlow.N0ReturnTrace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(155051944133939 : ℚ) / 1152921504606846976, (45432861504027 : ℚ) / 288230376151711744⟩, ⟨(-267343362929 : ℚ) / 2251799813685248, (-28540388977121 : ℚ) / 288230376151711744⟩, ⟨(111562038256157 : ℚ) / 1152921504606846976, (132056404915265 : ℚ) / 1152921504606846976⟩], ![⟨(206600429650461 : ℚ) / 288230376151711744, (488170824357503 : ℚ) / 576460752303423488⟩, ⟨(-1243967819120201 : ℚ) / 1152921504606846976, (-566969295853229 : ℚ) / 576460752303423488⟩, ⟨(204959570450505 : ℚ) / 1152921504606846976, (178314237106243 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.N0ReturnTrace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
