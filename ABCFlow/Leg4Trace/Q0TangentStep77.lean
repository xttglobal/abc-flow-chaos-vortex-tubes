/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState78
import ABCFlow.Leg4Data.Q0TangentState77
import ABCFlow.Leg4Trace.Q0Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(84290173804673 : ℚ) / 576460752303423488, (187436740342663 : ℚ) / 1152921504606846976⟩, ⟨(-210962195312383 : ℚ) / 1152921504606846976, (-200578096666583 : ℚ) / 1152921504606846976⟩, ⟨(-14245905831515 : ℚ) / 144115188075855872, (-39527067889395 : ℚ) / 576460752303423488⟩], ![⟨(162841506804313 : ℚ) / 288230376151711744, (766272458349563 : ℚ) / 1152921504606846976⟩, ⟨(-1061158907580807 : ℚ) / 1152921504606846976, (-483421199197113 : ℚ) / 576460752303423488⟩, ⟨(-13854836292981 : ℚ) / 144115188075855872, (51239615697115 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg4Trace.Q0.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
