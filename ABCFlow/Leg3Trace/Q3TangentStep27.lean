/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState28
import ABCFlow.Leg3Data.Q3TangentState27
import ABCFlow.Leg3Trace.Q3Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(5233377020881 : ℚ) / 1152921504606846976, (1490846150265 : ℚ) / 288230376151711744⟩, ⟨(-1388627839915 : ℚ) / 1152921504606846976, (-536181494555 : ℚ) / 576460752303423488⟩, ⟨(283924474241 : ℚ) / 72057594037927936, (5034638176065 : ℚ) / 1152921504606846976⟩], ![⟨(-2995979355719 : ℚ) / 288230376151711744, (-4151681804185 : ℚ) / 1152921504606846976⟩, ⟨(-713562982752133 : ℚ) / 1152921504606846976, (-691001572137775 : ℚ) / 1152921504606846976⟩, ⟨(-661037533982615 : ℚ) / 1152921504606846976, (-320961452787801 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg3Trace.Q3.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
