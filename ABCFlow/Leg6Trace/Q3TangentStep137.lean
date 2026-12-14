/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState138
import ABCFlow.Leg6Data.Q3TangentState137
import ABCFlow.Leg6Trace.Q3Step137

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step137 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step137
  inputBox := box137
  outputBox := box138
  tubeBox := ![![⟨(-149232319689561 : ℚ) / 576460752303423488, (-269954806596755 : ℚ) / 1152921504606846976⟩, ⟨(324415835168937 : ℚ) / 1152921504606846976, (334559067750299 : ℚ) / 1152921504606846976⟩, ⟨(190402728424863 : ℚ) / 1152921504606846976, (30816306169309 : ℚ) / 144115188075855872⟩], ![⟨(692153880756715 : ℚ) / 1152921504606846976, (842772596101879 : ℚ) / 1152921504606846976⟩, ⟨(-1361328196494957 : ℚ) / 1152921504606846976, (-1245181906737547 : ℚ) / 1152921504606846976⟩, ⟨(-149798150566229 : ℚ) / 1152921504606846976, (55972880235403 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step137_accepted : step137.check = true := by
  apply step137.check_of_parts ABCFlow.Leg6Trace.Q3.step137_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
