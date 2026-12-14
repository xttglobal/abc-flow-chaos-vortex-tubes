/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState123
import ABCFlow.N0ReturnData.Q3TangentState122
import ABCFlow.N0ReturnTrace.Q3Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(152813800473935 : ℚ) / 576460752303423488, (363434244003875 : ℚ) / 1152921504606846976⟩, ⟨(20004749161491 : ℚ) / 144115188075855872, (223498851057443 : ℚ) / 1152921504606846976⟩, ⟨(-224571050789171 : ℚ) / 576460752303423488, (-393182086226341 : ℚ) / 1152921504606846976⟩], ![⟨(168250039195783 : ℚ) / 144115188075855872, (1616699449926677 : ℚ) / 1152921504606846976⟩, ⟨(805202119082227 : ℚ) / 1152921504606846976, (68486100981421 : ℚ) / 72057594037927936⟩, ⟨(-122803650754777 : ℚ) / 72057594037927936, (-420665363878381 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.N0ReturnTrace.Q3.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
