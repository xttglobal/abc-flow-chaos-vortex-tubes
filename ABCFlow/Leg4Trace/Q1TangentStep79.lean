/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState80
import ABCFlow.Leg4Data.Q1TangentState79
import ABCFlow.Leg4Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(72240751619549 : ℚ) / 576460752303423488, (158443025303115 : ℚ) / 1152921504606846976⟩, ⟨(-814647664047 : ℚ) / 4503599627370496, (-203281819643657 : ℚ) / 1152921504606846976⟩, ⟨(-44039340577989 : ℚ) / 288230376151711744, (-143942099810489 : ℚ) / 1152921504606846976⟩], ![⟨(514039105146419 : ℚ) / 1152921504606846976, (598531701599347 : ℚ) / 1152921504606846976⟩, ⟨(-482197061211433 : ℚ) / 576460752303423488, (-459183542775785 : ℚ) / 576460752303423488⟩, ⟨(-380497767053029 : ℚ) / 1152921504606846976, (-59283130809441 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg4Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
