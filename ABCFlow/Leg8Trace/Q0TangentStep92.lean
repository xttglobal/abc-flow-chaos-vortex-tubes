/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState93
import ABCFlow.Leg8Data.Q0TangentState92
import ABCFlow.Leg8Trace.Q0Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-170833582295993 : ℚ) / 1152921504606846976, (-131929109788777 : ℚ) / 1152921504606846976⟩, ⟨(-532628725395173 : ℚ) / 576460752303423488, (-959065512331815 : ℚ) / 1152921504606846976⟩, ⟨(-1100043547898815 : ℚ) / 1152921504606846976, (-996854434256735 : ℚ) / 1152921504606846976⟩], ![⟨(-74969234408107 : ℚ) / 144115188075855872, (-479145484609153 : ℚ) / 1152921504606846976⟩, ⟨(-3619632697421349 : ℚ) / 1152921504606846976, (-812768689833365 : ℚ) / 288230376151711744⟩, ⟨(-3573142139900937 : ℚ) / 1152921504606846976, (-3204484764191387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg8Trace.Q0.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
