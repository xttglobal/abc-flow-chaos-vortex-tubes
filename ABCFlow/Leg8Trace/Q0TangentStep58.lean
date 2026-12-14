/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState59
import ABCFlow.Leg8Data.Q0TangentState58
import ABCFlow.Leg8Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(591429272799661 : ℚ) / 1152921504606846976, (655803898488779 : ℚ) / 1152921504606846976⟩, ⟨(-584165231284927 : ℚ) / 1152921504606846976, (-259883833960283 : ℚ) / 576460752303423488⟩, ⟨(56907610087845 : ℚ) / 144115188075855872, (506670535678801 : ℚ) / 1152921504606846976⟩], ![⟨(3038388936351177 : ℚ) / 1152921504606846976, (3381599459234537 : ℚ) / 1152921504606846976⟩, ⟨(-1724362586757435 : ℚ) / 576460752303423488, (-3109927083521881 : ℚ) / 1152921504606846976⟩, ⟨(4569314220315 : ℚ) / 2251799813685248, (2663808254883967 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg8Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
