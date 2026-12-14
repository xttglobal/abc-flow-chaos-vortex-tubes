/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState125
import ABCFlow.Leg4Data.Q1TangentState124
import ABCFlow.Leg4Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(336953646131357 : ℚ) / 1152921504606846976, (400543444025185 : ℚ) / 1152921504606846976⟩, ⟨(190968898109063 : ℚ) / 1152921504606846976, (259876842728797 : ℚ) / 1152921504606846976⟩, ⟨(-492133826384007 : ℚ) / 1152921504606846976, (-215012394678567 : ℚ) / 576460752303423488⟩], ![⟨(85687047830201 : ℚ) / 72057594037927936, (1654101419493889 : ℚ) / 1152921504606846976⟩, ⟨(861040860052127 : ℚ) / 1152921504606846976, (1160118829241817 : ℚ) / 1152921504606846976⟩, ⟨(-501920197313481 : ℚ) / 288230376151711744, (-855669393587593 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg4Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
