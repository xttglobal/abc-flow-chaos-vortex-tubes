/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState80
import ABCFlow.Leg8Data.Q2TangentState79
import ABCFlow.Leg8Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(146466399539027 : ℚ) / 1152921504606846976, (5019706749475 : ℚ) / 36028797018963968⟩, ⟨(-247808526804001 : ℚ) / 1152921504606846976, (-234833118582085 : ℚ) / 1152921504606846976⟩, ⟨(-244633380004129 : ℚ) / 1152921504606846976, (-13044383027523 : ℚ) / 72057594037927936⟩], ![⟨(469901601522907 : ℚ) / 1152921504606846976, (68452038768189 : ℚ) / 144115188075855872⟩, ⟨(-1011526329091 : ℚ) / 1125899906842624, (-1013939573909091 : ℚ) / 1152921504606846976⟩, ⟨(-608547378065093 : ℚ) / 1152921504606846976, (-461170690890225 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg8Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
