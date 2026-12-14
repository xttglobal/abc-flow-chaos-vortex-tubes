/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState6
import ABCFlow.Leg8Data.Q3TangentState5
import ABCFlow.Leg8Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-655959696299 : ℚ) / 1152921504606846976, (-538550741151 : ℚ) / 1152921504606846976⟩, ⟨(-533642057587 : ℚ) / 288230376151711744, (-2077217961509 : ℚ) / 1152921504606846976⟩, ⟨(523800820053 : ℚ) / 576460752303423488, (302720870133 : ℚ) / 288230376151711744⟩], ![⟨(-45597250665649 : ℚ) / 144115188075855872, (-175582334968161 : ℚ) / 576460752303423488⟩, ⟨(-101074485713343 : ℚ) / 1152921504606846976, (-27263814806731 : ℚ) / 576460752303423488⟩, ⟨(-96283183179831 : ℚ) / 1152921504606846976, (-18628519254315 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg8Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
