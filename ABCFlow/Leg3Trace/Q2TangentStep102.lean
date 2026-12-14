/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState103
import ABCFlow.Leg3Data.Q2TangentState102
import ABCFlow.Leg3Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-80219229376863 : ℚ) / 576460752303423488, (-66842018994743 : ℚ) / 576460752303423488⟩, ⟨(-794863736763393 : ℚ) / 1152921504606846976, (-176407300064817 : ℚ) / 288230376151711744⟩, ⟨(-853676085688235 : ℚ) / 1152921504606846976, (-762453906428587 : ℚ) / 1152921504606846976⟩], ![⟨(-552360676044259 : ℚ) / 1152921504606846976, (-216624685658399 : ℚ) / 576460752303423488⟩, ⟨(-12707425240743 : ℚ) / 4503599627370496, (-718715255427333 : ℚ) / 288230376151711744⟩, ⟨(-423469177763589 : ℚ) / 144115188075855872, (-3007290989768019 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg3Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
