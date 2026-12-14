/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState92
import ABCFlow.Leg6Data.Q3TangentState91
import ABCFlow.Leg6Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-9273342398611 : ℚ) / 576460752303423488, (-17009362848561 : ℚ) / 1152921504606846976⟩, ⟨(-60308292126011 : ℚ) / 1152921504606846976, (-59574201441559 : ℚ) / 1152921504606846976⟩, ⟨(-36588077761957 : ℚ) / 576460752303423488, (-70439608187119 : ℚ) / 1152921504606846976⟩], ![⟨(26915005694791 : ℚ) / 1152921504606846976, (19492613834333 : ℚ) / 576460752303423488⟩, ⟨(-518584625009595 : ℚ) / 576460752303423488, (-508608218218669 : ℚ) / 576460752303423488⟩, ⟨(-117698974461193 : ℚ) / 144115188075855872, (-920124558140801 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg6Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
