/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState89
import ABCFlow.Leg4Data.Q3TangentState88
import ABCFlow.Leg4Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(21507594732485 : ℚ) / 1152921504606846976, (43424738907401 : ℚ) / 1152921504606846976⟩, ⟨(-125678999070245 : ℚ) / 288230376151711744, (-440704557428209 : ℚ) / 1152921504606846976⟩, ⟨(-553071979790091 : ℚ) / 1152921504606846976, (-492290156866493 : ℚ) / 1152921504606846976⟩], ![⟨(8209967481271 : ℚ) / 1152921504606846976, (1338736306895 : ℚ) / 18014398509481984⟩, ⟨(-912016686949545 : ℚ) / 576460752303423488, (-50178510584125 : ℚ) / 36028797018963968⟩, ⟨(-449874857197821 : ℚ) / 288230376151711744, (-1570081701569761 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg4Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
