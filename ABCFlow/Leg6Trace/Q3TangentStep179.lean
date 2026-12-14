/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState180
import ABCFlow.Leg6Data.Q3TangentState179
import ABCFlow.Leg6Trace.Q3Step179

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step179 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step179
  inputBox := box179
  outputBox := box180
  tubeBox := ![![⟨(-276047410042121 : ℚ) / 1152921504606846976, (-110928586181603 : ℚ) / 576460752303423488⟩, ⟨(836012684213 : ℚ) / 576460752303423488, (71299802798821 : ℚ) / 1152921504606846976⟩, ⟨(401957818739197 : ℚ) / 1152921504606846976, (438296756773331 : ℚ) / 1152921504606846976⟩], ![⟨(771068544207697 : ℚ) / 1152921504606846976, (484656133561941 : ℚ) / 576460752303423488⟩, ⟨(-103606481040117 : ℚ) / 1152921504606846976, (134335877900087 : ℚ) / 1152921504606846976⟩, ⟨(-1273887808404567 : ℚ) / 1152921504606846976, (-1095774004291387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step179_accepted : step179.check = true := by
  apply step179.check_of_parts ABCFlow.Leg6Trace.Q3.step179_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
