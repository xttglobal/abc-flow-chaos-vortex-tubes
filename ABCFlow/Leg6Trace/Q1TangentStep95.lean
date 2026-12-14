/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState96
import ABCFlow.Leg6Data.Q1TangentState95
import ABCFlow.Leg6Trace.Q1Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-3632265461361 : ℚ) / 144115188075855872, (-12787213958593 : ℚ) / 576460752303423488⟩, ⟨(-27447592958901 : ℚ) / 576460752303423488, (-52050026752865 : ℚ) / 1152921504606846976⟩, ⟨(-81800769159993 : ℚ) / 1152921504606846976, (-39803811132183 : ℚ) / 576460752303423488⟩], ![⟨(78371769932261 : ℚ) / 1152921504606846976, (95604904757457 : ℚ) / 1152921504606846976⟩, ⟨(-67124276856389 : ℚ) / 72057594037927936, (-531779453521157 : ℚ) / 576460752303423488⟩, ⟨(-471613528449445 : ℚ) / 576460752303423488, (-930307007624821 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg6Trace.Q1.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
