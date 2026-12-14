/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState128
import ABCFlow.N0ReturnData.Q0TangentState127
import ABCFlow.N0ReturnTrace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(599125257926951 : ℚ) / 1152921504606846976, (307169910034259 : ℚ) / 576460752303423488⟩, ⟨(464087923173033 : ℚ) / 1152921504606846976, (932226233953 : ℚ) / 2251799813685248⟩, ⟨(-689081141557487 : ℚ) / 1152921504606846976, (-672950834343863 : ℚ) / 1152921504606846976⟩], ![⟨(651730523886429 : ℚ) / 288230376151711744, (2703848042243487 : ℚ) / 1152921504606846976⟩, ⟨(1059830505869363 : ℚ) / 576460752303423488, (137646020296275 : ℚ) / 72057594037927936⟩, ⟨(-762089869932995 : ℚ) / 288230376151711744, (-2944035736091561 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.N0ReturnTrace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
