/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState91
import ABCFlow.Leg4Data.Q0TangentState90
import ABCFlow.Leg4Trace.Q0Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-7707593192351 : ℚ) / 288230376151711744, (-2662514866723 : ℚ) / 1152921504606846976⟩, ⟨(-652510094156203 : ℚ) / 1152921504606846976, (-285999092669897 : ℚ) / 576460752303423488⟩, ⟨(-696019914874805 : ℚ) / 1152921504606846976, (-9681292989433 : ℚ) / 18014398509481984⟩], ![⟨(-163328291245265 : ℚ) / 1152921504606846976, (-71031426121715 : ℚ) / 1152921504606846976⟩, ⟨(-2294968731529311 : ℚ) / 1152921504606846976, (-2012019339852155 : ℚ) / 1152921504606846976⟩, ⟨(-2269163051148605 : ℚ) / 1152921504606846976, (-993835575114663 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg4Trace.Q0.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
