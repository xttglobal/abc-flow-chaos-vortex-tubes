/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState57
import ABCFlow.Leg4Data.Q2TangentState56
import ABCFlow.Leg4Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(93764766736093 : ℚ) / 288230376151711744, (430828898061187 : ℚ) / 1152921504606846976⟩, ⟨(-184695913555777 : ℚ) / 576460752303423488, (-316089357514279 : ℚ) / 1152921504606846976⟩, ⟨(290306443441663 : ℚ) / 1152921504606846976, (335809061816175 : ℚ) / 1152921504606846976⟩], ![⟨(2022309998932203 : ℚ) / 1152921504606846976, (2335925796181019 : ℚ) / 1152921504606846976⟩, ⟨(-2416094359388183 : ℚ) / 1152921504606846976, (-2123344551644263 : ℚ) / 1152921504606846976⟩, ⟨(1433263194798763 : ℚ) / 1152921504606846976, (865794456730749 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg4Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
