/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState91
import ABCFlow.Leg7Data.Q2TangentState90
import ABCFlow.Leg7Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-3959700679857 : ℚ) / 72057594037927936, (-26995127173683 : ℚ) / 1152921504606846976⟩, ⟨(-6312884653295 : ℚ) / 9007199254740992, (-709827931381621 : ℚ) / 1152921504606846976⟩, ⟨(-427464464713653 : ℚ) / 576460752303423488, (-761752053461891 : ℚ) / 1152921504606846976⟩], ![⟨(-148101749843929 : ℚ) / 576460752303423488, (-175346568026639 : ℚ) / 1152921504606846976⟩, ⟨(-1468138755505467 : ℚ) / 576460752303423488, (-1289681021925725 : ℚ) / 576460752303423488⟩, ⟨(-2885879883293757 : ℚ) / 1152921504606846976, (-2532822492688997 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg7Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
