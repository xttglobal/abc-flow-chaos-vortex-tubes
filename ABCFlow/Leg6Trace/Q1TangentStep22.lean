/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState23
import ABCFlow.Leg6Data.Q1TangentState22
import ABCFlow.Leg6Trace.Q1Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(-15512779774533 : ℚ) / 1152921504606846976, (-7054863982255 : ℚ) / 576460752303423488⟩, ⟨(-30626053789115 : ℚ) / 1152921504606846976, (-28642700623137 : ℚ) / 1152921504606846976⟩, ⟨(-4320309678901 : ℚ) / 576460752303423488, (-6783125046745 : ℚ) / 1152921504606846976⟩], ![⟨(-250015361871665 : ℚ) / 1152921504606846976, (-114214684245645 : ℚ) / 576460752303423488⟩, ⟨(136051290801557 : ℚ) / 288230376151711744, (77835461169157 : ℚ) / 144115188075855872⟩, ⟨(357549727829587 : ℚ) / 576460752303423488, (403599803708005 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg6Trace.Q1.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
