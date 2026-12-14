/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState97
import ABCFlow.N0ReturnData.Q0TangentState96
import ABCFlow.N0ReturnTrace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-255448833841641 : ℚ) / 1152921504606846976, (-234529072030233 : ℚ) / 1152921504606846976⟩, ⟨(-1221348228069707 : ℚ) / 1152921504606846976, (-1173322546949161 : ℚ) / 1152921504606846976⟩, ⟨(-634905559340505 : ℚ) / 576460752303423488, (-608059949124431 : ℚ) / 576460752303423488⟩], ![⟨(-868478559667365 : ℚ) / 1152921504606846976, (-805475596055807 : ℚ) / 1152921504606846976⟩, ⟨(-1095562394396195 : ℚ) / 288230376151711744, (-4191201623533825 : ℚ) / 1152921504606846976⟩, ⟨(-4423363585443171 : ℚ) / 1152921504606846976, (-4204675724746841 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.N0ReturnTrace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
