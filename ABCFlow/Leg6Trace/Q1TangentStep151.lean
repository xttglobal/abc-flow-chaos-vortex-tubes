/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState152
import ABCFlow.Leg6Data.Q1TangentState151
import ABCFlow.Leg6Trace.Q1Step151

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step151 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step151
  inputBox := box151
  outputBox := box152
  tubeBox := ![![⟨(101820395749635 : ℚ) / 1152921504606846976, (79724504104553 : ℚ) / 576460752303423488⟩, ⟨(1208543762375379 : ℚ) / 1152921504606846976, (1371284803581819 : ℚ) / 1152921504606846976⟩, ⟨(641727679638117 : ℚ) / 576460752303423488, (1439273081842753 : ℚ) / 1152921504606846976⟩], ![⟨(-256875888347875 : ℚ) / 576460752303423488, (-385575537732195 : ℚ) / 1152921504606846976⟩, ⟨(-3509667020687153 : ℚ) / 1152921504606846976, (-3067336344966339 : ℚ) / 1152921504606846976⟩, ⟨(-3330947691628837 : ℚ) / 1152921504606846976, (-2888109415571159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step151_accepted : step151.check = true := by
  apply step151.check_of_parts ABCFlow.Leg6Trace.Q1.step151_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
