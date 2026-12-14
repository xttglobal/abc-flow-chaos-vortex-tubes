/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState117
import ABCFlow.N0ReturnData.Q2TangentState116
import ABCFlow.N0ReturnTrace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(119980203705441 : ℚ) / 1152921504606846976, (36118802596169 : ℚ) / 288230376151711744⟩, ⟨(-92965538729371 : ℚ) / 1152921504606846976, (-53529373576793 : ℚ) / 1152921504606846976⟩, ⟨(-139528074724483 : ℚ) / 576460752303423488, (-135959205437711 : ℚ) / 576460752303423488⟩], ![⟨(278925525882797 : ℚ) / 576460752303423488, (666810617459207 : ℚ) / 1152921504606846976⟩, ⟨(-274617334846049 : ℚ) / 1152921504606846976, (-6466004179919 : ℚ) / 72057594037927936⟩, ⟨(-139334366825917 : ℚ) / 144115188075855872, (-527710249927861 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.N0ReturnTrace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
