/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState73
import ABCFlow.N0ReturnData.Q2TangentState72
import ABCFlow.N0ReturnTrace.Q2Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(124888888279801 : ℚ) / 576460752303423488, (142761036612945 : ℚ) / 576460752303423488⟩, ⟨(-282486132178525 : ℚ) / 1152921504606846976, (-250376768001105 : ℚ) / 1152921504606846976⟩, ⟨(9754408639785 : ℚ) / 1152921504606846976, (57529778852273 : ℚ) / 1152921504606846976⟩], ![⟨(1135648610676753 : ℚ) / 1152921504606846976, (338307991196089 : ℚ) / 288230376151711744⟩, ⟨(-808958636619285 : ℚ) / 576460752303423488, (-1402019004801159 : ℚ) / 1152921504606846976⟩, ⟨(244040052313739 : ℚ) / 576460752303423488, (734276053408373 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.N0ReturnTrace.Q2.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
