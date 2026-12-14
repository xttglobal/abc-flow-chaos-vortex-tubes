/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState5
import ABCFlow.Leg6Data.Q3TangentState4
import ABCFlow.Leg6Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-12936287742593 : ℚ) / 1152921504606846976, (-12665598818487 : ℚ) / 1152921504606846976⟩, ⟨(-3340666737013 : ℚ) / 576460752303423488, (-5376620254125 : ℚ) / 1152921504606846976⟩, ⟨(64950228663 : ℚ) / 72057594037927936, (1251888416861 : ℚ) / 1152921504606846976⟩], ![⟨(-12723607989817 : ℚ) / 1152921504606846976, (-1078369066003 : ℚ) / 144115188075855872⟩, ⟨(106495323839891 : ℚ) / 1152921504606846976, (54422189244311 : ℚ) / 576460752303423488⟩, ⟨(26364861981239 : ℚ) / 576460752303423488, (66696862555453 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg6Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
