/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState19
import ABCFlow.Leg7Data.Q0TangentState18
import ABCFlow.Leg7Trace.Q0Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1929670884775 : ℚ) / 1152921504606846976, (550467605495 : ℚ) / 288230376151711744⟩, ⟨(-222031721277 : ℚ) / 576460752303423488, (-377089306689 : ℚ) / 1152921504606846976⟩, ⟨(2197087577869 : ℚ) / 1152921504606846976, (300111532849 : ℚ) / 144115188075855872⟩], ![⟨(-48706074558393 : ℚ) / 576460752303423488, (-41580768731283 : ℚ) / 576460752303423488⟩, ⟨(-495567765391153 : ℚ) / 1152921504606846976, (-465737591202891 : ℚ) / 1152921504606846976⟩, ⟨(-58546727218741 : ℚ) / 144115188075855872, (-439499882116253 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg7Trace.Q0.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
