/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState11
import ABCFlow.Leg4Data.Q2TangentState10
import ABCFlow.Leg4Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(36431898947 : ℚ) / 288230376151711744, (311901592917 : ℚ) / 1152921504606846976⟩, ⟨(-1142876326805 : ℚ) / 1152921504606846976, (-1001458650399 : ℚ) / 1152921504606846976⟩, ⟨(552875215277 : ℚ) / 576460752303423488, (1143951455527 : ℚ) / 1152921504606846976⟩], ![⟨(-261026879784619 : ℚ) / 1152921504606846976, (-234928015381747 : ℚ) / 1152921504606846976⟩, ⟨(-8441045291463 : ℚ) / 36028797018963968, (-239199261051557 : ℚ) / 1152921504606846976⟩, ⟨(-232460599315915 : ℚ) / 1152921504606846976, (-203569118416669 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg4Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
