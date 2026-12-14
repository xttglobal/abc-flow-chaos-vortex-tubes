/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState4
import ABCFlow.Leg6Data.Q1TangentState3
import ABCFlow.Leg6Trace.Q1Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-12666648014021 : ℚ) / 1152921504606846976, (-12469851111107 : ℚ) / 1152921504606846976⟩, ⟨(-2718012211157 : ℚ) / 576460752303423488, (-4069045556269 : ℚ) / 1152921504606846976⟩, ⟨(103427946801 : ℚ) / 144115188075855872, (270450188933 : ℚ) / 288230376151711744⟩], ![⟨(-8626620634749 : ℚ) / 1152921504606846976, (-5210097016023 : ℚ) / 1152921504606846976⟩, ⟨(105021768793093 : ℚ) / 1152921504606846976, (106499399709217 : ℚ) / 1152921504606846976⟩, ⟨(39214579762095 : ℚ) / 1152921504606846976, (102988133089 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg6Trace.Q1.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
