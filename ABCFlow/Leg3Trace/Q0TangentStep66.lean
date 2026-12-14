/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState67
import ABCFlow.Leg3Data.Q0TangentState66
import ABCFlow.Leg3Trace.Q0Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(224451967377613 : ℚ) / 576460752303423488, (499852241928183 : ℚ) / 1152921504606846976⟩, ⟨(-119971644294405 : ℚ) / 288230376151711744, (-432495633687819 : ℚ) / 1152921504606846976⟩, ⟨(36347014817891 : ℚ) / 144115188075855872, (345207672710799 : ℚ) / 1152921504606846976⟩], ![⟨(1330424836133889 : ℚ) / 576460752303423488, (1504292119368037 : ℚ) / 576460752303423488⟩, ⟨(-3261897436272399 : ℚ) / 1152921504606846976, (-2921819173627077 : ℚ) / 1152921504606846976⟩, ⟨(1066050599480999 : ℚ) / 576460752303423488, (1228742565620697 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg3Trace.Q0.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
