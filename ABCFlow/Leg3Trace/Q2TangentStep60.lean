/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState61
import ABCFlow.Leg3Data.Q2TangentState60
import ABCFlow.Leg3Trace.Q2Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(70906918961755 : ℚ) / 144115188075855872, (608801119222065 : ℚ) / 1152921504606846976⟩, ⟨(-558856157053345 : ℚ) / 1152921504606846976, (-128471340671533 : ℚ) / 288230376151711744⟩, ⟨(438134442924973 : ℚ) / 1152921504606846976, (470570109745945 : ℚ) / 1152921504606846976⟩], ![⟨(1762567240759257 : ℚ) / 576460752303423488, (1896338338712431 : ℚ) / 576460752303423488⟩, ⟨(-3905043015533009 : ℚ) / 1152921504606846976, (-1809843959063095 : ℚ) / 576460752303423488⟩, ⟨(2827135278315073 : ℚ) / 1152921504606846976, (3088553718517069 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg3Trace.Q2.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
