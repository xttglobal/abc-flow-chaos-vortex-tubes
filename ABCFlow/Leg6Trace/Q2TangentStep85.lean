/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState86
import ABCFlow.Leg6Data.Q2TangentState85
import ABCFlow.Leg6Trace.Q2Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(-7756676183869 : ℚ) / 576460752303423488, (-7280411703849 : ℚ) / 576460752303423488⟩, ⟨(-59724741168023 : ℚ) / 1152921504606846976, (-29650684395855 : ℚ) / 576460752303423488⟩, ⟨(-3436990860203 : ℚ) / 72057594037927936, (-25378108320141 : ℚ) / 576460752303423488⟩], ![⟨(-24393983175901 : ℚ) / 576460752303423488, (-31463754275993 : ℚ) / 1152921504606846976⟩, ⟨(-915337555205683 : ℚ) / 1152921504606846976, (-223138516390459 : ℚ) / 288230376151711744⟩, ⟨(-774366893997025 : ℚ) / 1152921504606846976, (-362522110030265 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg6Trace.Q2.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
