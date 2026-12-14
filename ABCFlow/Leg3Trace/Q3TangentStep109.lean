/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState110
import ABCFlow.Leg3Data.Q3TangentState109
import ABCFlow.Leg3Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-4416429742445 : ℚ) / 1152921504606846976, (7264937498765 : ℚ) / 576460752303423488⟩, ⟨(-333159632293627 : ℚ) / 1152921504606846976, (-283160322016937 : ℚ) / 1152921504606846976⟩, ⟨(-192610773759099 : ℚ) / 576460752303423488, (-337458363781991 : ℚ) / 1152921504606846976⟩], ![⟨(93252284046155 : ℚ) / 1152921504606846976, (172027428079619 : ℚ) / 1152921504606846976⟩, ⟨(-1341610866867 : ℚ) / 1125899906842624, (-1156265883630329 : ℚ) / 1152921504606846976⟩, ⟨(-1555067553429493 : ℚ) / 1152921504606846976, (-1360520000260559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg3Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
