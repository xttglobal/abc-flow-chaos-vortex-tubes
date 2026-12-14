/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState173
import ABCFlow.Leg6Data.Q0TangentState172
import ABCFlow.Leg6Trace.Q0Step172

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step172 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step172
  inputBox := box172
  outputBox := box173
  tubeBox := ![![⟨(-9351376119657 : ℚ) / 144115188075855872, (-45139788312597 : ℚ) / 1152921504606846976⟩, ⟨(372935127071161 : ℚ) / 1152921504606846976, (447737710883841 : ℚ) / 1152921504606846976⟩, ⟨(238435557089657 : ℚ) / 576460752303423488, (541576844517177 : ℚ) / 1152921504606846976⟩], ![⟨(323729346727797 : ℚ) / 1152921504606846976, (203446304767345 : ℚ) / 576460752303423488⟩, ⟨(-1164826881070495 : ℚ) / 1152921504606846976, (-943882886764149 : ℚ) / 1152921504606846976⟩, ⟨(-1312872056933227 : ℚ) / 1152921504606846976, (-570304720594067 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step172_accepted : step172.check = true := by
  apply step172.check_of_parts ABCFlow.Leg6Trace.Q0.step172_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
