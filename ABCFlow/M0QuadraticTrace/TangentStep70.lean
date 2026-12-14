/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState71
import ABCFlow.M0QuadraticData.TangentState70
import ABCFlow.M0QuadraticTrace.Step70

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step70 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(-244636624273427 : ℚ) / 576460752303423488, (-120246586141305 : ℚ) / 288230376151711744⟩, ⟨(9978554958081 : ℚ) / 36028797018963968, (159843393819 : ℚ) / 562949953421312⟩, ⟨(-120105604907925 : ℚ) / 288230376151711744, (-118137522090417 : ℚ) / 288230376151711744⟩], ![⟨(1293982818339119 : ℚ) / 576460752303423488, (1314430078138627 : ℚ) / 576460752303423488⟩, ⟨(-134091335107823 : ℚ) / 72057594037927936, (-2114713107999977 : ℚ) / 1152921504606846976⟩, ⟨(719699317898901 : ℚ) / 288230376151711744, (1458962143851235 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts M0QuadraticTrace.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
