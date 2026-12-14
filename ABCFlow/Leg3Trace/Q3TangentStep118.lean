/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState119
import ABCFlow.Leg3Data.Q3TangentState118
import ABCFlow.Leg3Trace.Q3Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(142898378894967 : ℚ) / 1152921504606846976, (170306450065889 : ℚ) / 1152921504606846976⟩, ⟨(-11395061316135 : ℚ) / 576460752303423488, (7504427162465 : ℚ) / 576460752303423488⟩, ⟨(-269159570116843 : ℚ) / 1152921504606846976, (-251676641347833 : ℚ) / 1152921504606846976⟩], ![⟨(726104059756087 : ℚ) / 1152921504606846976, (867144415573631 : ℚ) / 1152921504606846976⟩, ⟨(4453125361209 : ℚ) / 1152921504606846976, (191637746052855 : ℚ) / 1152921504606846976⟩, ⟨(-628312616485055 : ℚ) / 576460752303423488, (-1141950510297601 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg3Trace.Q3.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
