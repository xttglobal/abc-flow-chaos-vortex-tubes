/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState91
import ABCFlow.N0ReturnData.Q0TangentState90
import ABCFlow.N0ReturnTrace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-92884055578381 : ℚ) / 1152921504606846976, (-14541841814583 : ℚ) / 288230376151711744⟩, ⟨(-405254918132005 : ℚ) / 576460752303423488, (-716509935970863 : ℚ) / 1152921504606846976⟩, ⟨(-52992386065121 : ℚ) / 72057594037927936, (-189551786097841 : ℚ) / 288230376151711744⟩], ![⟨(-381170417389211 : ℚ) / 1152921504606846976, (-66697007970601 : ℚ) / 288230376151711744⟩, ⟨(-2947146571565061 : ℚ) / 1152921504606846976, (-2604002905667647 : ℚ) / 1152921504606846976⟩, ⟨(-1450342441296963 : ℚ) / 576460752303423488, (-2561717215080735 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.N0ReturnTrace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
