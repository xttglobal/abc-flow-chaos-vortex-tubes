/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState57
import ABCFlow.Leg4Data.Q3TangentState56
import ABCFlow.Leg4Trace.Q3Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(374930802192837 : ℚ) / 1152921504606846976, (430713766783619 : ℚ) / 1152921504606846976⟩, ⟨(-46155053348115 : ℚ) / 144115188075855872, (-315934857712763 : ℚ) / 1152921504606846976⟩, ⟨(290188419368111 : ℚ) / 1152921504606846976, (335700826346607 : ℚ) / 1152921504606846976⟩], ![⟨(2027950397241665 : ℚ) / 1152921504606846976, (2342581581514473 : ℚ) / 1152921504606846976⟩, ⟨(-75682500458995 : ℚ) / 36028797018963968, (-532048148827907 : ℚ) / 288230376151711744⟩, ⟨(359263227927351 : ℚ) / 288230376151711744, (3391043671515 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg4Trace.Q3.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
