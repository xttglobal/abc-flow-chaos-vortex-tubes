/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState43
import ABCFlow.M0QuadraticData.TangentState42
import ABCFlow.M0QuadraticTrace.Step42

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step42 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(-26122413723601 : ℚ) / 576460752303423488, (-44611846994599 : ℚ) / 1152921504606846976⟩, ⟨(26538922904995 : ℚ) / 1152921504606846976, (16017716544457 : ℚ) / 576460752303423488⟩, ⟨(-9295119272617 : ℚ) / 288230376151711744, (-31503287058383 : ℚ) / 1152921504606846976⟩], ![⟨(240252178584951 : ℚ) / 1152921504606846976, (8915953801787 : ℚ) / 36028797018963968⟩, ⟨(207781271869315 : ℚ) / 576460752303423488, (59745864996609 : ℚ) / 144115188075855872⟩, ⟨(401585000492713 : ℚ) / 576460752303423488, (814400792057847 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts M0QuadraticTrace.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
