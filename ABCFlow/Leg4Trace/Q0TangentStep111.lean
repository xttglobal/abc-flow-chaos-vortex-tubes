/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState112
import ABCFlow.Leg4Data.Q0TangentState111
import ABCFlow.Leg4Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(613881373329 : ℚ) / 144115188075855872, (6505487447505 : ℚ) / 288230376151711744⟩, ⟨(-183691814682743 : ℚ) / 576460752303423488, (-310836319142461 : ℚ) / 1152921504606846976⟩, ⟨(-432049774285709 : ℚ) / 1152921504606846976, (-94989978642305 : ℚ) / 288230376151711744⟩], ![⟨(113245727916567 : ℚ) / 1152921504606846976, (187657959769677 : ℚ) / 1152921504606846976⟩, ⟨(-1269248477319173 : ℚ) / 1152921504606846976, (-33127347379937 : ℚ) / 36028797018963968⟩, ⟨(-1470685338749987 : ℚ) / 1152921504606846976, (-1289207091165725 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg4Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
