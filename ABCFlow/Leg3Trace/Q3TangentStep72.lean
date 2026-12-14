/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState73
import ABCFlow.Leg3Data.Q3TangentState72
import ABCFlow.Leg3Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(223014565481879 : ℚ) / 1152921504606846976, (255117568109091 : ℚ) / 1152921504606846976⟩, ⟨(-252233913430487 : ℚ) / 1152921504606846976, (-223229854224175 : ℚ) / 1152921504606846976⟩, ⟨(13903584882507 : ℚ) / 1152921504606846976, (56467217502123 : ℚ) / 1152921504606846976⟩], ![⟨(72246950068773 : ℚ) / 72057594037927936, (172177432183529 : ℚ) / 144115188075855872⟩, ⟨(-409983415720001 : ℚ) / 288230376151711744, (-1419651451933715 : ℚ) / 1152921504606846976⟩, ⟨(516231635532685 : ℚ) / 1152921504606846976, (382754975729061 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg3Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
