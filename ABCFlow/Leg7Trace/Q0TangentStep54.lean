/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState55
import ABCFlow.Leg7Data.Q0TangentState54
import ABCFlow.Leg7Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(80870089625655 : ℚ) / 288230376151711744, (375845493629623 : ℚ) / 1152921504606846976⟩, ⟨(-153574324805185 : ℚ) / 576460752303423488, (-259213281373319 : ℚ) / 1152921504606846976⟩, ⟨(60293561538393 : ℚ) / 288230376151711744, (282647018965623 : ℚ) / 1152921504606846976⟩], ![⟨(850661550167833 : ℚ) / 576460752303423488, (1988921398350429 : ℚ) / 1152921504606846976⟩, ⟨(-2127035348340641 : ℚ) / 1152921504606846976, (-234419628281071 : ℚ) / 144115188075855872⟩, ⟨(1009292592009605 : ℚ) / 1152921504606846976, (1282946267258171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg7Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
