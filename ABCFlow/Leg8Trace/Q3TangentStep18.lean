/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState19
import ABCFlow.Leg8Data.Q3TangentState18
import ABCFlow.Leg8Trace.Q3Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(2046327486665 : ℚ) / 1152921504606846976, (73042148249 : ℚ) / 36028797018963968⟩, ⟨(-429365695799 : ℚ) / 1152921504606846976, (-179646301671 : ℚ) / 576460752303423488⟩, ⟨(2357204613499 : ℚ) / 1152921504606846976, (2576749613635 : ℚ) / 1152921504606846976⟩], ![⟨(-97903918439157 : ℚ) / 1152921504606846976, (-41757151577375 : ℚ) / 576460752303423488⟩, ⟨(-487221625030123 : ℚ) / 1152921504606846976, (-229679806442525 : ℚ) / 576460752303423488⟩, ⟨(-227073134052907 : ℚ) / 576460752303423488, (-426674201190983 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg8Trace.Q3.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
