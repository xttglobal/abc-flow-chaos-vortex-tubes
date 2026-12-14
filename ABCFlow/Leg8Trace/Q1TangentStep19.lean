/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState20
import ABCFlow.Leg8Data.Q1TangentState19
import ABCFlow.Leg8Trace.Q1Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2337584358115 : ℚ) / 1152921504606846976, (2658256574493 : ℚ) / 1152921504606846976⟩, ⟨(-192325192851 : ℚ) / 576460752303423488, (-169002607805 : ℚ) / 576460752303423488⟩, ⟨(2577149904857 : ℚ) / 1152921504606846976, (706094062949 : ℚ) / 288230376151711744⟩], ![⟨(-84976192088981 : ℚ) / 1152921504606846976, (-18007429439037 : ℚ) / 288230376151711744⟩, ⟨(-514892222489749 : ℚ) / 1152921504606846976, (-243462599989929 : ℚ) / 576460752303423488⟩, ⟨(-481058792685919 : ℚ) / 1152921504606846976, (-226840312581007 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg8Trace.Q1.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
