/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState53
import ABCFlow.Leg4Data.Q1TangentState52
import ABCFlow.Leg4Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(102450586614317 : ℚ) / 576460752303423488, (1873486883963 : ℚ) / 9007199254740992⟩, ⟨(-95617963218649 : ℚ) / 576460752303423488, (-160184350823951 : ℚ) / 1152921504606846976⟩, ⟨(76567739938111 : ℚ) / 576460752303423488, (181006821781573 : ℚ) / 1152921504606846976⟩], ![⟨(1084590259715111 : ℚ) / 1152921504606846976, (639358702865677 : ℚ) / 576460752303423488⟩, ⟨(-733671686578335 : ℚ) / 576460752303423488, (-327184962963435 : ℚ) / 288230376151711744⟩, ⟨(519279041879237 : ℚ) / 1152921504606846976, (177807770948957 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg4Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
