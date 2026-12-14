/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState101
import ABCFlow.Leg7Data.Q3TangentState100
import ABCFlow.Leg7Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-138964530538233 : ℚ) / 576460752303423488, (-256865915799385 : ℚ) / 1152921504606846976⟩, ⟨(-1304471714636395 : ℚ) / 1152921504606846976, (-606056669067977 : ℚ) / 576460752303423488⟩, ⟨(-1372782915263251 : ℚ) / 1152921504606846976, (-160641492633563 : ℚ) / 144115188075855872⟩], ![⟨(-911558143551839 : ℚ) / 1152921504606846976, (-814384584015659 : ℚ) / 1152921504606846976⟩, ⟨(-146106554734971 : ℚ) / 36028797018963968, (-1079791462448013 : ℚ) / 288230376151711744⟩, ⟨(-2389004782747871 : ℚ) / 576460752303423488, (-1110692931487775 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg7Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
