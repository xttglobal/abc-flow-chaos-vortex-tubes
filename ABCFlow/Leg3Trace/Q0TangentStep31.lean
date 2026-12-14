/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState32
import ABCFlow.Leg3Data.Q0TangentState31
import ABCFlow.Leg3Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(4460009901477 : ℚ) / 576460752303423488, (10242773270883 : ℚ) / 1152921504606846976⟩, ⟨(-3616397868247 : ℚ) / 1152921504606846976, (-719634290271 : ℚ) / 288230376151711744⟩, ⟨(434634793959 : ℚ) / 72057594037927936, (7794990764525 : ℚ) / 1152921504606846976⟩], ![⟨(20743531902661 : ℚ) / 1152921504606846976, (30712316355693 : ℚ) / 1152921504606846976⟩, ⟨(-48263576027139 : ℚ) / 72057594037927936, (-378985233491353 : ℚ) / 576460752303423488⟩, ⟨(-173221743904463 : ℚ) / 288230376151711744, (-686060000402817 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg3Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
