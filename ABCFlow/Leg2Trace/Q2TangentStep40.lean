/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState41
import ABCFlow.Leg2Data.Q2TangentState40
import ABCFlow.Leg2Trace.Q2Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(35306165481373 : ℚ) / 1152921504606846976, (41156732782555 : ℚ) / 1152921504606846976⟩, ⟨(-754198914869 : ℚ) / 36028797018963968, (-19926108911531 : ℚ) / 1152921504606846976⟩, ⟨(24161608101997 : ℚ) / 1152921504606846976, (28136759312511 : ℚ) / 1152921504606846976⟩], ![⟨(180219191255265 : ℚ) / 1152921504606846976, (13449002391889 : ℚ) / 72057594037927936⟩, ⟨(-815098165249493 : ℚ) / 1152921504606846976, (-808187932928031 : ℚ) / 1152921504606846976⟩, ⟨(-534997949677687 : ℚ) / 1152921504606846976, (-122318655462249 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg2Trace.Q2.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
