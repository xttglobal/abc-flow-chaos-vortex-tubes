/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState89
import ABCFlow.Leg4Data.Q2TangentState88
import ABCFlow.Leg4Trace.Q2Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(21292712278111 : ℚ) / 1152921504606846976, (2700894550839 : ℚ) / 72057594037927936⟩, ⟨(-502830620547229 : ℚ) / 1152921504606846976, (-220400381023699 : ℚ) / 576460752303423488⟩, ⟨(-553129573297437 : ℚ) / 1152921504606846976, (-246172179393675 : ℚ) / 576460752303423488⟩], ![⟨(7189574741735 : ℚ) / 1152921504606846976, (84260569394327 : ℚ) / 1152921504606846976⟩, ⟨(-907745420641497 : ℚ) / 576460752303423488, (-1598191142148661 : ℚ) / 1152921504606846976⟩, ⟨(-895083638286373 : ℚ) / 576460752303423488, (-1561831238042145 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg4Trace.Q2.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
