/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState13
import ABCFlow.Leg4Data.Q1TangentState12
import ABCFlow.Leg4Trace.Q1Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(478258323797 : ℚ) / 1152921504606846976, (323311384131 : ℚ) / 576460752303423488⟩, ⟨(-873470273569 : ℚ) / 1152921504606846976, (-368843379287 : ℚ) / 576460752303423488⟩, ⟨(1190850288453 : ℚ) / 1152921504606846976, (1251156845671 : ℚ) / 1152921504606846976⟩], ![⟨(-26410960330549 : ℚ) / 144115188075855872, (-186360309717017 : ℚ) / 1152921504606846976⟩, ⟨(-20258634996953 : ℚ) / 72057594037927936, (-296450852278813 : ℚ) / 1152921504606846976⟩, ⟨(-289234289867729 : ℚ) / 1152921504606846976, (-130317489782007 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg4Trace.Q1.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
