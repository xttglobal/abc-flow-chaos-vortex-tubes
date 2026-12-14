/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState74
import ABCFlow.Leg4Data.Q2TangentState73
import ABCFlow.Leg4Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(248489666796311 : ℚ) / 1152921504606846976, (285261969167755 : ℚ) / 1152921504606846976⟩, ⟨(-35490126980303 : ℚ) / 144115188075855872, (-31292682386931 : ℚ) / 144115188075855872⟩, ⟨(28563313207075 : ℚ) / 1152921504606846976, (76648856884267 : ℚ) / 1152921504606846976⟩], ![⟨(1132565403965779 : ℚ) / 1152921504606846976, (676758885114317 : ℚ) / 576460752303423488⟩, ⟨(-799822517639653 : ℚ) / 576460752303423488, (-689280006743295 : ℚ) / 576460752303423488⟩, ⟨(559368879775661 : ℚ) / 1152921504606846976, (402844226563635 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg4Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
