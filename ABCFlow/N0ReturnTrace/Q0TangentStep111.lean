/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState112
import ABCFlow.N0ReturnData.Q0TangentState111
import ABCFlow.N0ReturnTrace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(34571561509755 : ℚ) / 1152921504606846976, (26527159014505 : ℚ) / 576460752303423488⟩, ⟨(-137308336443987 : ℚ) / 576460752303423488, (-229103599031893 : ℚ) / 1152921504606846976⟩, ⟨(-349041182343313 : ℚ) / 1152921504606846976, (-156298040555883 : ℚ) / 576460752303423488⟩], ![⟨(117605688515275 : ℚ) / 576460752303423488, (152096927546471 : ℚ) / 576460752303423488⟩, ⟨(-490888938741601 : ℚ) / 576460752303423488, (-100427152786153 : ℚ) / 144115188075855872⟩, ⟨(-627773831940759 : ℚ) / 576460752303423488, (-141002714569967 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.N0ReturnTrace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
