/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState101
import ABCFlow.Leg2Data.Q2TangentState100
import ABCFlow.Leg2Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-211590339156099 : ℚ) / 1152921504606846976, (-188220206335739 : ℚ) / 1152921504606846976⟩, ⟨(-248137974146493 : ℚ) / 288230376151711744, (-451470837078447 : ℚ) / 576460752303423488⟩, ⟨(-1053351109506601 : ℚ) / 1152921504606846976, (-965178530616813 : ℚ) / 1152921504606846976⟩], ![⟨(-366211156949859 : ℚ) / 576460752303423488, (-313471407481521 : ℚ) / 576460752303423488⟩, ⟨(-1926801988441447 : ℚ) / 576460752303423488, (-1744788900214705 : ℚ) / 576460752303423488⟩, ⟨(-1985974166057727 : ℚ) / 576460752303423488, (-3618018660288227 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg2Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
