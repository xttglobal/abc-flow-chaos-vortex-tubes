/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState91
import ABCFlow.N0ReturnData.Q2TangentState90
import ABCFlow.N0ReturnTrace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-5777400789819 : ℚ) / 72057594037927936, (-28846264013313 : ℚ) / 576460752303423488⟩, ⟨(-101292170756583 : ℚ) / 144115188075855872, (-716258898574849 : ℚ) / 1152921504606846976⟩, ⟨(-847826842906755 : ℚ) / 1152921504606846976, (-758095971370861 : ℚ) / 1152921504606846976⟩], ![⟨(-47818222947303 : ℚ) / 144115188075855872, (-267071238968731 : ℚ) / 1152921504606846976⟩, ⟨(-2969971948444715 : ℚ) / 1152921504606846976, (-2623837814731061 : ℚ) / 1152921504606846976⟩, ⟨(-731126932312251 : ℚ) / 288230376151711744, (-2582695651950039 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.N0ReturnTrace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
