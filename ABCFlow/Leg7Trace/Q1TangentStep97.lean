/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState98
import ABCFlow.Leg7Data.Q1TangentState97
import ABCFlow.Leg7Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-2258073823127 : ℚ) / 9007199254740992, (-66047954714993 : ℚ) / 288230376151711744⟩, ⟨(-21752031247427 : ℚ) / 18014398509481984, (-666536020194833 : ℚ) / 576460752303423488⟩, ⟨(-1445610988621283 : ℚ) / 1152921504606846976, (-1380359545691755 : ℚ) / 1152921504606846976⟩], ![⟨(-243813261952915 : ℚ) / 288230376151711744, (-899876981668783 : ℚ) / 1152921504606846976⟩, ⟨(-1235472764558259 : ℚ) / 288230376151711744, (-2353413473266643 : ℚ) / 576460752303423488⟩, ⟨(-1244747616046835 : ℚ) / 288230376151711744, (-18412963569999 : ℚ) / 4503599627370496⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg7Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
