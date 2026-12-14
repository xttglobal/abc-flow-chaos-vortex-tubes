/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState19
import ABCFlow.Leg3Data.Q3TangentState18
import ABCFlow.Leg3Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(834536666143 : ℚ) / 576460752303423488, (476675248659 : ℚ) / 288230376151711744⟩, ⟨(-347270819869 : ℚ) / 1152921504606846976, (-72567161409 : ℚ) / 288230376151711744⟩, ⟨(481108335253 : ℚ) / 288230376151711744, (2103783840811 : ℚ) / 1152921504606846976⟩], ![⟨(-49070993062675 : ℚ) / 576460752303423488, (-41880272184993 : ℚ) / 576460752303423488⟩, ⟨(-243121034810579 : ℚ) / 576460752303423488, (-458598966945227 : ℚ) / 1152921504606846976⟩, ⟨(-226382778364005 : ℚ) / 576460752303423488, (-425417331699303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg3Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
