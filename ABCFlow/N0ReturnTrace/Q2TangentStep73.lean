/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState74
import ABCFlow.N0ReturnData.Q2TangentState73
import ABCFlow.N0ReturnTrace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(225185936648231 : ℚ) / 1152921504606846976, (255694741072239 : ℚ) / 1152921504606846976⟩, ⟨(-257453433867929 : ℚ) / 1152921504606846976, (-28951221801877 : ℚ) / 144115188075855872⟩, ⟨(-29594507271759 : ℚ) / 1152921504606846976, (14236579020985 : ℚ) / 1152921504606846976⟩], ![⟨(987236324574827 : ℚ) / 1152921504606846976, (1173770432807661 : ℚ) / 1152921504606846976⟩, ⟨(-1445328151179947 : ℚ) / 1152921504606846976, (-1264843532391991 : ℚ) / 1152921504606846976⟩, ⟨(293685414237325 : ℚ) / 1152921504606846976, (257774625894633 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.N0ReturnTrace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
