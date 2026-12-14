/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState3
import ABCFlow.N0ReturnTrace.Q3TangentStep1
import ABCFlow.N0ReturnTrace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-780586734487 : ℚ) / 1152921504606846976, (-746472245757 : ℚ) / 1152921504606846976⟩, ⟨(-996607234225 : ℚ) / 576460752303423488, (-1900171661871 : ℚ) / 1152921504606846976⟩, ⟨(448387593419 : ℚ) / 1152921504606846976, (84467947355 : ℚ) / 144115188075855872⟩], ![⟨(-378952294472189 : ℚ) / 1152921504606846976, (-94231267344223 : ℚ) / 288230376151711744⟩, ⟨(37477509804001 : ℚ) / 1152921504606846976, (21515798611839 : ℚ) / 288230376151711744⟩, ⟨(-613311493801 : ℚ) / 18014398509481984, (-25220740091445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.N0ReturnTrace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
