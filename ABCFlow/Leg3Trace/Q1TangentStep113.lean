/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState114
import ABCFlow.Leg3Data.Q1TangentState113
import ABCFlow.Leg3Trace.Q1Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(7201180054649 : ℚ) / 144115188075855872, (73805603018521 : ℚ) / 1152921504606846976⟩, ⟨(-11279146882425 : ℚ) / 72057594037927936, (-144816998169457 : ℚ) / 1152921504606846976⟩, ⟨(-67621821202993 : ℚ) / 288230376151711744, (-124681386330801 : ℚ) / 576460752303423488⟩], ![⟨(171811616170467 : ℚ) / 576460752303423488, (417537310140339 : ℚ) / 1152921504606846976⟩, ⟨(-89161666910885 : ℚ) / 144115188075855872, (-275228792546819 : ℚ) / 576460752303423488⟩, ⟨(-1126708117675437 : ℚ) / 1152921504606846976, (-522767008716747 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg3Trace.Q1.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
