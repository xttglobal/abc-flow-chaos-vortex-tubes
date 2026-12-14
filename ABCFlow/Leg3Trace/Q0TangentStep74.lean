/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState75
import ABCFlow.Leg3Data.Q0TangentState74
import ABCFlow.Leg3Trace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(11328101947665 : ℚ) / 72057594037927936, (204336511633555 : ℚ) / 1152921504606846976⟩, ⟨(-52722550994389 : ℚ) / 288230376151711744, (-192951842576067 : ℚ) / 1152921504606846976⟩, ⟨(-54382447220253 : ℚ) / 1152921504606846976, (-9308312331961 : ℚ) / 576460752303423488⟩], ![⟨(862326232388677 : ℚ) / 1152921504606846976, (1021923059618135 : ℚ) / 1152921504606846976⟩, ⟨(-162705699120813 : ℚ) / 144115188075855872, (-576382978640399 : ℚ) / 576460752303423488⟩, ⟨(138753560319273 : ℚ) / 1152921504606846976, (169195606393791 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg3Trace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
