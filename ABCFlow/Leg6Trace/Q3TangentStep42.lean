/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState43
import ABCFlow.Leg6Data.Q3TangentState42
import ABCFlow.Leg6Trace.Q3Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(13778483229633 : ℚ) / 1152921504606846976, (7378523534575 : ℚ) / 576460752303423488⟩, ⟨(-23817368623309 : ℚ) / 1152921504606846976, (-22967357935529 : ℚ) / 1152921504606846976⟩, ⟨(6915386602839 : ℚ) / 1152921504606846976, (274799534083 : ℚ) / 36028797018963968⟩], ![⟨(161244813319105 : ℚ) / 1152921504606846976, (175983005501939 : ℚ) / 1152921504606846976⟩, ⟨(88489696198587 : ℚ) / 576460752303423488, (60142832694855 : ℚ) / 288230376151711744⟩, ⟨(579493898189103 : ℚ) / 1152921504606846976, (622774342466913 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg6Trace.Q3.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
