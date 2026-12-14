/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState52
import ABCFlow.Leg2Data.Q2TangentState51
import ABCFlow.Leg2Trace.Q2Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(197904498279343 : ℚ) / 1152921504606846976, (115676703731249 : ℚ) / 576460752303423488⟩, ⟨(-181894567500007 : ℚ) / 1152921504606846976, (-9521957960995 : ℚ) / 72057594037927936⟩, ⟨(145217335804945 : ℚ) / 1152921504606846976, (42844940945069 : ℚ) / 288230376151711744⟩], ![⟨(1141021167477249 : ℚ) / 1152921504606846976, (1342952135083429 : ℚ) / 1152921504606846976⟩, ⟨(-1534262049295841 : ℚ) / 1152921504606846976, (-342535158148053 : ℚ) / 288230376151711744⟩, ⟨(131158713540007 : ℚ) / 288230376151711744, (721573219395375 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg2Trace.Q2.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
