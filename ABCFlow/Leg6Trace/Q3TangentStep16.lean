/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState17
import ABCFlow.Leg6Data.Q3TangentState16
import ABCFlow.Leg6Trace.Q3Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(-18055261602967 : ℚ) / 1152921504606846976, (-17759832861383 : ℚ) / 1152921504606846976⟩, ⟨(-5176021163473 : ℚ) / 288230376151711744, (-9698372212807 : ℚ) / 576460752303423488⟩, ⟨(-429935182559 : ℚ) / 576460752303423488, (-219686892471 : ℚ) / 1152921504606846976⟩], ![⟨(-130815851912235 : ℚ) / 1152921504606846976, (-14348288201119 : ℚ) / 144115188075855872⟩, ⟨(124419671097577 : ℚ) / 576460752303423488, (280819385135435 : ℚ) / 1152921504606846976⟩, ⟨(166650386734479 : ℚ) / 576460752303423488, (189514994959657 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg6Trace.Q3.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
