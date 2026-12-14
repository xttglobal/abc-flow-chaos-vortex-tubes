/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState54
import ABCFlow.N0ReturnData.Q1TangentState53
import ABCFlow.N0ReturnTrace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(72377757605263 : ℚ) / 288230376151711744, (336170138677635 : ℚ) / 1152921504606846976⟩, ⟨(-275083303514241 : ℚ) / 1152921504606846976, (-232280524477209 : ℚ) / 1152921504606846976⟩, ⟨(27039586869955 : ℚ) / 144115188075855872, (253285186788255 : ℚ) / 1152921504606846976⟩], ![⟨(783118213569027 : ℚ) / 576460752303423488, (57165466357335 : ℚ) / 36028797018963968⟩, ⟨(-1954116234303859 : ℚ) / 1152921504606846976, (-1723226858011821 : ℚ) / 1152921504606846976⟩, ⟨(939732951432027 : ℚ) / 1152921504606846976, (1190271447128859 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.N0ReturnTrace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
