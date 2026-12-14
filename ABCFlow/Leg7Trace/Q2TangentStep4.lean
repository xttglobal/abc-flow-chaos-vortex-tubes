/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState5
import ABCFlow.Leg7Data.Q2TangentState4
import ABCFlow.Leg7Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-181166252429 : ℚ) / 288230376151711744, (-160691266351 : ℚ) / 288230376151711744⟩, ⟨(-2068633147463 : ℚ) / 1152921504606846976, (-507225155795 : ℚ) / 288230376151711744⟩, ⟨(839386308199 : ℚ) / 1152921504606846976, (1026741972213 : ℚ) / 1152921504606846976⟩], ![⟨(-371076591046423 : ℚ) / 1152921504606846976, (-362236907789787 : ℚ) / 1152921504606846976⟩, ⟨(-53061127278027 : ℚ) / 1152921504606846976, (-1279355641405 : ℚ) / 288230376151711744⟩, ⟨(-2512186079711 : ℚ) / 36028797018963968, (-7573047249631 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg7Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
