/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState20
import ABCFlow.Leg7Data.Q3TangentState19
import ABCFlow.Leg7Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(2200665070519 : ℚ) / 1152921504606846976, (312424512147 : ℚ) / 144115188075855872⟩, ⟨(-400511391163 : ℚ) / 1152921504606846976, (-177319406793 : ℚ) / 576460752303423488⟩, ⟨(2399120606083 : ℚ) / 1152921504606846976, (2628559770879 : ℚ) / 1152921504606846976⟩], ![⟨(-84425452913877 : ℚ) / 1152921504606846976, (-71589287581419 : ℚ) / 1152921504606846976⟩, ⟨(-525932608033879 : ℚ) / 1152921504606846976, (-495682116896639 : ℚ) / 1152921504606846976⟩, ⟨(-15547861541271 : ℚ) / 36028797018963968, (-58564635309995 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg7Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
