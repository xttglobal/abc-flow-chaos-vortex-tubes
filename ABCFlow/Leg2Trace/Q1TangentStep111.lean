/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState112
import ABCFlow.Leg2Data.Q1TangentState111
import ABCFlow.Leg2Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(15982678321829 : ℚ) / 576460752303423488, (24582688676539 : ℚ) / 576460752303423488⟩, ⟨(-128477874694243 : ℚ) / 576460752303423488, (-214530828355485 : ℚ) / 1152921504606846976⟩, ⟨(-163103745679027 : ℚ) / 576460752303423488, (-146090035540681 : ℚ) / 576460752303423488⟩], ![⟨(117276757179033 : ℚ) / 576460752303423488, (75876026500055 : ℚ) / 288230376151711744⟩, ⟨(-988973962204705 : ℚ) / 1152921504606846976, (-810225497918443 : ℚ) / 1152921504606846976⟩, ⟨(-1262748041342779 : ℚ) / 1152921504606846976, (-1134641223256383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg2Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
