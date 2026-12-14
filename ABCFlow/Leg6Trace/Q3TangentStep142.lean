/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState143
import ABCFlow.Leg6Data.Q3TangentState142
import ABCFlow.Leg6Trace.Q3Step142

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step142 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step142
  inputBox := box142
  outputBox := box143
  tubeBox := ![![⟨(-99336362255875 : ℚ) / 576460752303423488, (-177116905933663 : ℚ) / 1152921504606846976⟩, ⟨(406679325182085 : ℚ) / 1152921504606846976, (450498164924031 : ℚ) / 1152921504606846976⟩, ⟨(3565232937565 : ℚ) / 9007199254740992, (518752162029203 : ℚ) / 1152921504606846976⟩], ![⟨(73791402474587 : ℚ) / 288230376151711744, (382623476025839 : ℚ) / 1152921504606846976⟩, ⟨(-1374805101422481 : ℚ) / 1152921504606846976, (-159571927087841 : ℚ) / 144115188075855872⟩, ⟨(-968973062251729 : ℚ) / 1152921504606846976, (-96914716973729 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step142_accepted : step142.check = true := by
  apply step142.check_of_parts ABCFlow.Leg6Trace.Q3.step142_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
