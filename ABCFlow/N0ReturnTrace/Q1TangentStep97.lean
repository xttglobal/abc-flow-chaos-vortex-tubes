/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState98
import ABCFlow.N0ReturnData.Q1TangentState97
import ABCFlow.N0ReturnTrace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-256591129380817 : ℚ) / 1152921504606846976, (-244790844518167 : ℚ) / 1152921504606846976⟩, ⟨(-301697783903981 : ℚ) / 288230376151711744, (-294931171098493 : ℚ) / 288230376151711744⟩, ⟨(-1257227956350799 : ℚ) / 1152921504606846976, (-154233521191127 : ℚ) / 144115188075855872⟩], ![⟨(-107556247800389 : ℚ) / 144115188075855872, (-829157137041901 : ℚ) / 1152921504606846976⟩, ⟨(-271772839540107 : ℚ) / 72057594037927936, (-4227343349900249 : ℚ) / 1152921504606846976⟩, ⟨(-2200533840841269 : ℚ) / 576460752303423488, (-4289344868665361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.N0ReturnTrace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
