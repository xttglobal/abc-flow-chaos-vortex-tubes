/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState122
import ABCFlow.Leg6Data.Q3TangentState121
import ABCFlow.Leg6Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(-1019593734606865 : ℚ) / 1152921504606846976, (-118725297686077 : ℚ) / 144115188075855872⟩, ⟨(827119682275001 : ℚ) / 1152921504606846976, (903590226918921 : ℚ) / 1152921504606846976⟩, ⟨(-385121010873181 : ℚ) / 576460752303423488, (-360185998727503 : ℚ) / 576460752303423488⟩], ![⟨(4197498440359423 : ℚ) / 1152921504606846976, (4523887577679323 : ℚ) / 1152921504606846976⟩, ⟨(-4760923896219357 : ℚ) / 1152921504606846976, (-2205379705409789 : ℚ) / 576460752303423488⟩, ⟨(3368577400409477 : ℚ) / 1152921504606846976, (115499349367971 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg6Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
