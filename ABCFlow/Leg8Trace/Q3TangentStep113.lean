/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState114
import ABCFlow.Leg8Data.Q3TangentState113
import ABCFlow.Leg8Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(70349805954487 : ℚ) / 1152921504606846976, (45184105396753 : ℚ) / 576460752303423488⟩, ⟨(-218112664314011 : ℚ) / 1152921504606846976, (-174454974953619 : ℚ) / 1152921504606846976⟩, ⟨(-163720680810515 : ℚ) / 576460752303423488, (-301538950943773 : ℚ) / 1152921504606846976⟩], ![⟨(176445091302535 : ℚ) / 576460752303423488, (430182859161973 : ℚ) / 1152921504606846976⟩, ⟨(-725732147706641 : ℚ) / 1152921504606846976, (-8710766474515 : ℚ) / 18014398509481984⟩, ⟨(-71745179498805 : ℚ) / 72057594037927936, (-1063761424769825 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg8Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
