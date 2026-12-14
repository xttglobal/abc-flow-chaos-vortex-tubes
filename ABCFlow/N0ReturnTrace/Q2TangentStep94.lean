/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState95
import ABCFlow.N0ReturnData.Q2TangentState94
import ABCFlow.N0ReturnTrace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-55857723882021 : ℚ) / 288230376151711744, (-94998529156819 : ℚ) / 576460752303423488⟩, ⟨(-1162426637044543 : ℚ) / 1152921504606846976, (-133959206628907 : ℚ) / 144115188075855872⟩, ⟨(-1198178980099099 : ℚ) / 1152921504606846976, (-553333983870475 : ℚ) / 576460752303423488⟩], ![⟨(-795146201576553 : ℚ) / 1152921504606846976, (-686648305449149 : ℚ) / 1152921504606846976⟩, ⟨(-4211423099597077 : ℚ) / 1152921504606846976, (-967267620761663 : ℚ) / 288230376151711744⟩, ⟨(-2097537424750937 : ℚ) / 576460752303423488, (-1920607920500329 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.N0ReturnTrace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
