/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState80
import ABCFlow.N0ReturnData.Q2TangentState79
import ABCFlow.N0ReturnTrace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(135234937020559 : ℚ) / 1152921504606846976, (18534514953247 : ℚ) / 144115188075855872⟩, ⟨(-231989803253203 : ℚ) / 1152921504606846976, (-219433969561207 : ℚ) / 1152921504606846976⟩, ⟨(-231071909539687 : ℚ) / 1152921504606846976, (-98795284701959 : ℚ) / 576460752303423488⟩], ![⟨(229644129403615 : ℚ) / 576460752303423488, (535085167862081 : ℚ) / 1152921504606846976⟩, ⟨(-128378815658883 : ℚ) / 144115188075855872, (-244979753453 : ℚ) / 281474976710656⟩, ⟨(-615266669808277 : ℚ) / 1152921504606846976, (-469946516614413 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.N0ReturnTrace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
