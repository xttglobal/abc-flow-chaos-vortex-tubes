/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState23
import ABCFlow.M0QuadraticData.TangentState22
import ABCFlow.M0QuadraticTrace.Step22

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step22 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(-1555887408087 : ℚ) / 576460752303423488, (-85710337851 : ℚ) / 36028797018963968⟩, ⟨(387855182925 : ℚ) / 1152921504606846976, (456489835959 : ℚ) / 1152921504606846976⟩, ⟨(-2955475119469 : ℚ) / 1152921504606846976, (-1338740280825 : ℚ) / 576460752303423488⟩], ![⟨(17615458181601 : ℚ) / 288230376151711744, (77282672396287 : ℚ) / 1152921504606846976⟩, ⟨(564241610766051 : ℚ) / 1152921504606846976, (591444490745049 : ℚ) / 1152921504606846976⟩, ⟨(34660944063861 : ℚ) / 72057594037927936, (583383011234917 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts M0QuadraticTrace.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
