/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState127
import ABCFlow.Leg8Data.Q0TangentState126
import ABCFlow.Leg8Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(584141430599473 : ℚ) / 1152921504606846976, (656477037843707 : ℚ) / 1152921504606846976⟩, ⟨(441194469218003 : ℚ) / 1152921504606846976, (509503934793077 : ℚ) / 1152921504606846976⟩, ⟨(-736938675811441 : ℚ) / 1152921504606846976, (-665522774828395 : ℚ) / 1152921504606846976⟩], ![⟨(9327947586823 : ℚ) / 4503599627370496, (2717546115931683 : ℚ) / 1152921504606846976⟩, ⟨(1903930004338499 : ℚ) / 1152921504606846976, (2211178956111871 : ℚ) / 1152921504606846976⟩, ⟨(-1532640083497393 : ℚ) / 576460752303423488, (-1363756540837537 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg8Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
