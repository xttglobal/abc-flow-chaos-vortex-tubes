/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState80
import ABCFlow.Leg7Data.Q1TangentState79
import ABCFlow.Leg7Trace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(83742047232365 : ℚ) / 576460752303423488, (184129670499069 : ℚ) / 1152921504606846976⟩, ⟨(-7809519667247 : ℚ) / 36028797018963968, (-15108729176283 : ℚ) / 72057594037927936⟩, ⟨(-27660150880479 : ℚ) / 144115188075855872, (-45848156168807 : ℚ) / 288230376151711744⟩], ![⟨(72666184120851 : ℚ) / 144115188075855872, (679125921876473 : ℚ) / 1152921504606846976⟩, ⟨(-1148174082910393 : ℚ) / 1152921504606846976, (-69006488473897 : ℚ) / 72057594037927936⟩, ⟨(-519347196240335 : ℚ) / 1152921504606846976, (-87910974662181 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg7Trace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
