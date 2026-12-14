/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState86
import ABCFlow.Leg4Data.Q0TangentState85
import ABCFlow.Leg4Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(76346524045595 : ℚ) / 1152921504606846976, (90830569571501 : ℚ) / 1152921504606846976⟩, ⟨(-344586130958959 : ℚ) / 1152921504606846976, (-153312771327249 : ℚ) / 576460752303423488⟩, ⟨(-392204498846299 : ℚ) / 1152921504606846976, (-87158183192553 : ℚ) / 288230376151711744⟩], ![⟨(199367783703149 : ℚ) / 1152921504606846976, (258263876109113 : ℚ) / 1152921504606846976⟩, ⟨(-321191548939815 : ℚ) / 288230376151711744, (-1159092600838313 : ℚ) / 1152921504606846976⟩, ⟨(-150074220598809 : ℚ) / 144115188075855872, (-516910146140947 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg4Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
