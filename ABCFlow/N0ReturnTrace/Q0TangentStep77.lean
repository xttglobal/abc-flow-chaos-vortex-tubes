/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState78
import ABCFlow.N0ReturnData.Q0TangentState77
import ABCFlow.N0ReturnTrace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(158154976052295 : ℚ) / 1152921504606846976, (174251947476301 : ℚ) / 1152921504606846976⟩, ⟨(-26639207164251 : ℚ) / 144115188075855872, (-209628629094985 : ℚ) / 1152921504606846976⟩, ⟨(-83142506322561 : ℚ) / 576460752303423488, (-132426890108471 : ℚ) / 1152921504606846976⟩], ![⟨(72755131339993 : ℚ) / 144115188075855872, (679782464654531 : ℚ) / 1152921504606846976⟩, ⟨(-525046170638957 : ℚ) / 576460752303423488, (-247362211650771 : ℚ) / 288230376151711744⟩, ⟨(-336770947892871 : ℚ) / 1152921504606846976, (-90743254270467 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.N0ReturnTrace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
