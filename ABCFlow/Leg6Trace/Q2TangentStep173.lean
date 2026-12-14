/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState174
import ABCFlow.Leg6Data.Q2TangentState173
import ABCFlow.Leg6Trace.Q2Step173

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step173 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step173
  inputBox := box173
  outputBox := box174
  tubeBox := ![![⟨(-97438933784323 : ℚ) / 1152921504606846976, (-8586206759695 : ℚ) / 144115188075855872⟩, ⟨(318893443510413 : ℚ) / 1152921504606846976, (194205063560009 : ℚ) / 576460752303423488⟩, ⟨(221649708836749 : ℚ) / 576460752303423488, (497852182081547 : ℚ) / 1152921504606846976⟩], ![⟨(380279158605601 : ℚ) / 1152921504606846976, (231966199523031 : ℚ) / 576460752303423488⟩, ⟨(-505799093795339 : ℚ) / 576460752303423488, (-801153147964659 : ℚ) / 1152921504606846976⟩, ⟨(-614341775304367 : ℚ) / 576460752303423488, (-1081417668117191 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step173_accepted : step173.check = true := by
  apply step173.check_of_parts ABCFlow.Leg6Trace.Q2.step173_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
