/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState88
import ABCFlow.Leg3Data.Q3TangentState87
import ABCFlow.Leg3Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(1263726194889 : ℚ) / 288230376151711744, (6816473429067 : ℚ) / 288230376151711744⟩, ⟨(-480390571842699 : ℚ) / 1152921504606846976, (-421025910558517 : ℚ) / 1152921504606846976⟩, ⟨(-131067943560735 : ℚ) / 288230376151711744, (-466760674627865 : ℚ) / 1152921504606846976⟩], ![⟨(-26819236169463 : ℚ) / 576460752303423488, (8866804694207 : ℚ) / 288230376151711744⟩, ⟨(-2036127917757701 : ℚ) / 1152921504606846976, (-112078247534445 : ℚ) / 72057594037927936⟩, ⟨(-499884803937489 : ℚ) / 288230376151711744, (-1748782469062799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg3Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
