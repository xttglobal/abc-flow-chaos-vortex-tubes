/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState52
import ABCFlow.Leg3Data.Q2TangentState51
import ABCFlow.Leg3Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(92199616293449 : ℚ) / 576460752303423488, (107812776101259 : ℚ) / 576460752303423488⟩, ⟨(-169437981708291 : ℚ) / 1152921504606846976, (-141884283172823 : ℚ) / 1152921504606846976⟩, ⟨(135412941782159 : ℚ) / 1152921504606846976, (79932778751097 : ℚ) / 576460752303423488⟩], ![⟨(1120536436857743 : ℚ) / 1152921504606846976, (1319298086744185 : ℚ) / 1152921504606846976⟩, ⟨(-1513524947565573 : ℚ) / 1152921504606846976, (-338132644609817 : ℚ) / 288230376151711744⟩, ⟨(63585923817555 : ℚ) / 144115188075855872, (21969915227769 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg3Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
