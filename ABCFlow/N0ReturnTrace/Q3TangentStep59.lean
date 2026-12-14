/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState60
import ABCFlow.N0ReturnData.Q3TangentState59
import ABCFlow.N0ReturnTrace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(606327009307573 : ℚ) / 1152921504606846976, (661953050919033 : ℚ) / 1152921504606846976⟩, ⟨(-149862289895801 : ℚ) / 288230376151711744, (-541757789085671 : ℚ) / 1152921504606846976⟩, ⟨(467543644391091 : ℚ) / 1152921504606846976, (511629052392271 : ℚ) / 1152921504606846976⟩], ![⟨(1670535347227415 : ℚ) / 576460752303423488, (3658736776216825 : ℚ) / 1152921504606846976⟩, ⟨(-467987566645607 : ℚ) / 144115188075855872, (-3418454590487945 : ℚ) / 1152921504606846976⟩, ⟨(2633104015199797 : ℚ) / 1152921504606846976, (22943297158001 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.N0ReturnTrace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
