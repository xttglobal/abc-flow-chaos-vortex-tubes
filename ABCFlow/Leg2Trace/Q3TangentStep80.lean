/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState81
import ABCFlow.Leg2Data.Q3TangentState80
import ABCFlow.Leg2Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(14462924026439 : ℚ) / 144115188075855872, (127230772639885 : ℚ) / 1152921504606846976⟩, ⟨(-115996810970473 : ℚ) / 576460752303423488, (-215542871011817 : ℚ) / 1152921504606846976⟩, ⟨(-3854499839471 : ℚ) / 18014398509481984, (-214401874150909 : ℚ) / 1152921504606846976⟩], ![⟨(50589570748373 : ℚ) / 144115188075855872, (473591543724577 : ℚ) / 1152921504606846976⟩, ⟨(-534283276297541 : ℚ) / 576460752303423488, (-1022390004455381 : ℚ) / 1152921504606846976⟩, ⟨(-188694016798105 : ℚ) / 288230376151711744, (-152256632666311 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg2Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
