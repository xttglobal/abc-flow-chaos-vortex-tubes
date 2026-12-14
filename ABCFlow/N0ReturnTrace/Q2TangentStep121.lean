/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState122
import ABCFlow.N0ReturnData.Q2TangentState121
import ABCFlow.N0ReturnTrace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(262108633366797 : ℚ) / 1152921504606846976, (39009541032787 : ℚ) / 144115188075855872⟩, ⟨(109026495629403 : ℚ) / 1152921504606846976, (83147501411013 : ℚ) / 576460752303423488⟩, ⟨(-401377172854995 : ℚ) / 1152921504606846976, (-177402800603919 : ℚ) / 576460752303423488⟩], ![⟨(1153940615388841 : ℚ) / 1152921504606846976, (693208584232003 : ℚ) / 576460752303423488⟩, ⟨(582195735902639 : ℚ) / 1152921504606846976, (841000190859495 : ℚ) / 1152921504606846976⟩, ⟨(-433523007764549 : ℚ) / 288230376151711744, (-748149061517339 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.N0ReturnTrace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
