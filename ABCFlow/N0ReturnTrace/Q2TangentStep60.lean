/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState61
import ABCFlow.N0ReturnData.Q2TangentState60
import ABCFlow.N0ReturnTrace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(80824544537171 : ℚ) / 144115188075855872, (692429670938095 : ℚ) / 1152921504606846976⟩, ⟨(-318027839912265 : ℚ) / 576460752303423488, (-586127545950761 : ℚ) / 1152921504606846976⟩, ⟨(249086538649183 : ℚ) / 576460752303423488, (533744454989313 : ℚ) / 1152921504606846976⟩], ![⟨(1776454997244895 : ℚ) / 576460752303423488, (3813408705593971 : ℚ) / 1152921504606846976⟩, ⟨(-1964653919524865 : ℚ) / 576460752303423488, (-3649768090263933 : ℚ) / 1152921504606846976⟩, ⟨(2847468420225987 : ℚ) / 1152921504606846976, (775667111225261 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.N0ReturnTrace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
