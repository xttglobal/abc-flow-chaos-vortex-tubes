/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState33
import ABCFlow.Leg3Data.Q1TangentState32
import ABCFlow.Leg3Trace.Q1Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5117772418633 : ℚ) / 576460752303423488, (2943969998445 : ℚ) / 288230376151711744⟩, ⟨(-563295434425 : ℚ) / 144115188075855872, (-112839398611 : ℚ) / 36028797018963968⟩, ⟨(7790081346385 : ℚ) / 1152921504606846976, (8764933131665 : ℚ) / 1152921504606846976⟩], ![⟨(1917706304589 : ℚ) / 72057594037927936, (41758188941053 : ℚ) / 1152921504606846976⟩, ⟨(-781840578993131 : ℚ) / 1152921504606846976, (-769849382838361 : ℚ) / 1152921504606846976⟩, ⟨(-691582559219013 : ℚ) / 1152921504606846976, (-86082355728983 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg3Trace.Q1.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
