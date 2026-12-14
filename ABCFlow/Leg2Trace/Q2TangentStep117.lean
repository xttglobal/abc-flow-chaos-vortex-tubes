/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState118
import ABCFlow.Leg2Data.Q2TangentState117
import ABCFlow.Leg2Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(131321916499115 : ℚ) / 1152921504606846976, (78514411700921 : ℚ) / 576460752303423488⟩, ⟨(-53645241721295 : ℚ) / 1152921504606846976, (-7782416257351 : ℚ) / 576460752303423488⟩, ⟨(-269573340180227 : ℚ) / 1152921504606846976, (-256827548086641 : ℚ) / 1152921504606846976⟩], ![⟨(160481580211121 : ℚ) / 288230376151711744, (766225537400743 : ℚ) / 1152921504606846976⟩, ⟨(-63840195032931 : ℚ) / 576460752303423488, (50764990902769 : ℚ) / 1152921504606846976⟩, ⟨(-588151118155609 : ℚ) / 576460752303423488, (-34023033312207 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg2Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
