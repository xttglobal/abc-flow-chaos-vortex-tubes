/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState50
import ABCFlow.M0QuadraticData.TangentState49
import ABCFlow.M0QuadraticTrace.Step49

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step49 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(-79267043464555 : ℚ) / 576460752303423488, (-33713494111519 : ℚ) / 288230376151711744⟩, ⟨(5913505400003 : ℚ) / 72057594037927936, (14151946641591 : ℚ) / 144115188075855872⟩, ⟨(-61755236095149 : ℚ) / 576460752303423488, (-103375188487499 : ℚ) / 1152921504606846976⟩], ![⟨(733730736595837 : ℚ) / 1152921504606846976, (219550005241795 : ℚ) / 288230376151711744⟩, ⟨(-8363358412345 : ℚ) / 36028797018963968, (-116848551231581 : ℚ) / 1152921504606846976⟩, ⟨(1056174375364885 : ℚ) / 1152921504606846976, (289778877232371 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts M0QuadraticTrace.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
