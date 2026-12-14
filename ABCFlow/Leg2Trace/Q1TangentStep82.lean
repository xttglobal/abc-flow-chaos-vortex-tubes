/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState83
import ABCFlow.Leg2Data.Q1TangentState82
import ABCFlow.Leg2Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(11485703779827 : ℚ) / 144115188075855872, (26176040231867 : ℚ) / 288230376151711744⟩, ⟨(-34986441247541 : ℚ) / 144115188075855872, (-252655354739449 : ℚ) / 1152921504606846976⟩, ⟨(-316507339163429 : ℚ) / 1152921504606846976, (-139975320229807 : ℚ) / 576460752303423488⟩], ![⟨(4500173960755 : ℚ) / 18014398509481984, (350361668046793 : ℚ) / 1152921504606846976⟩, ⟨(-1209333321250219 : ℚ) / 1152921504606846976, (-557592788514879 : ℚ) / 576460752303423488⟩, ⟨(-1041719145718307 : ℚ) / 1152921504606846976, (-110454916736403 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg2Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
