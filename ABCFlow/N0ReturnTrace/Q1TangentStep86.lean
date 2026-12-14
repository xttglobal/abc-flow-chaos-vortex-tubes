/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState87
import ABCFlow.N0ReturnData.Q1TangentState86
import ABCFlow.N0ReturnTrace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(12940094431567 : ℚ) / 576460752303423488, (24329733635927 : ℚ) / 576460752303423488⟩, ⟨(-488239311843793 : ℚ) / 1152921504606846976, (-26780294472803 : ℚ) / 72057594037927936⟩, ⟨(-67465395256033 : ℚ) / 144115188075855872, (-240273187905059 : ℚ) / 576460752303423488⟩], ![⟨(14899043062795 : ℚ) / 1152921504606846976, (97527300939913 : ℚ) / 1152921504606846976⟩, ⟨(-114783820553281 : ℚ) / 72057594037927936, (-1623126758247307 : ℚ) / 1152921504606846976⟩, ⟨(-1791438784789577 : ℚ) / 1152921504606846976, (-1563237709797615 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.N0ReturnTrace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
