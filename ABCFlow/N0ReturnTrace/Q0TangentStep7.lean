/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState8
import ABCFlow.N0ReturnData.Q0TangentState7
import ABCFlow.N0ReturnTrace.Q0Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-91540859491 : ℚ) / 288230376151711744, (-197634485935 : ℚ) / 1152921504606846976⟩, ⟨(-1857881063737 : ℚ) / 1152921504606846976, (-1722041404645 : ℚ) / 1152921504606846976⟩, ⟨(1197124818071 : ℚ) / 1152921504606846976, (1284591770843 : ℚ) / 1152921504606846976⟩], ![⟨(-41687172090327 : ℚ) / 144115188075855872, (-155480464476103 : ℚ) / 576460752303423488⟩, ⟨(-178672088358637 : ℚ) / 1152921504606846976, (-138403822096407 : ℚ) / 1152921504606846976⟩, ⟨(-73186425841081 : ℚ) / 576460752303423488, (-59799287134999 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.N0ReturnTrace.Q0.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
