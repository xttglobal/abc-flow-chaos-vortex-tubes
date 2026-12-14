/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState57
import ABCFlow.N0ReturnData.Q2TangentState56
import ABCFlow.N0ReturnTrace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(221393231632727 : ℚ) / 576460752303423488, (502297290190931 : ℚ) / 1152921504606846976⟩, ⟨(-217055997060785 : ℚ) / 576460752303423488, (-187986053500923 : ℚ) / 576460752303423488⟩, ⟨(338115868557621 : ℚ) / 1152921504606846976, (192845707420641 : ℚ) / 576460752303423488⟩], ![⟨(2367680203789 : ℚ) / 1125899906842624, (2762516683081849 : ℚ) / 1152921504606846976⟩, ⟨(-1413642425908331 : ℚ) / 576460752303423488, (-19551597385983 : ℚ) / 9007199254740992⟩, ⟨(1755718088630081 : ℚ) / 1152921504606846976, (1036936030782929 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.N0ReturnTrace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
