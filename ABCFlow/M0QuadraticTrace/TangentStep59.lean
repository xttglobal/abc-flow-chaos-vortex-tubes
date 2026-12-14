/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState60
import ABCFlow.M0QuadraticData.TangentState59
import ABCFlow.M0QuadraticTrace.Step59

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step59 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(-308929989164429 : ℚ) / 576460752303423488, (-559233161392801 : ℚ) / 1152921504606846976⟩, ⟨(27410496735457 : ℚ) / 72057594037927936, (486714973196643 : ℚ) / 1152921504606846976⟩, ⟨(-140657823581585 : ℚ) / 288230376151711744, (-251665265981637 : ℚ) / 576460752303423488⟩], ![⟨(3120024750502227 : ℚ) / 1152921504606846976, (3491939463450913 : ℚ) / 1152921504606846976⟩, ⟨(-176130094792747 : ℚ) / 72057594037927936, (-38501159996819 : ℚ) / 18014398509481984⟩, ⟨(1604605694372675 : ℚ) / 576460752303423488, (3580559093299269 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts M0QuadraticTrace.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
