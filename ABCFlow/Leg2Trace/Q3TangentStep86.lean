/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState87
import ABCFlow.Leg2Data.Q3TangentState86
import ABCFlow.Leg2Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(24829045776833 : ℚ) / 1152921504606846976, (1436508207719 : ℚ) / 36028797018963968⟩, ⟨(-453974464868025 : ℚ) / 1152921504606846976, (-6226122695361 : ℚ) / 18014398509481984⟩, ⟨(-502055485241709 : ℚ) / 1152921504606846976, (-27939815513067 : ℚ) / 72057594037927936⟩], ![⟨(4569146995051 : ℚ) / 288230376151711744, (25303610329617 : ℚ) / 288230376151711744⟩, ⟨(-1845374606554883 : ℚ) / 1152921504606846976, (-1631262946298783 : ℚ) / 1152921504606846976⟩, ⟨(-1801581519009135 : ℚ) / 1152921504606846976, (-1572424532938121 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg2Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
