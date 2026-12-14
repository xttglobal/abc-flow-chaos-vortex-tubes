/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState62
import ABCFlow.Leg3Data.Q1TangentState61
import ABCFlow.Leg3Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(591638996586483 : ℚ) / 1152921504606846976, (310040377450459 : ℚ) / 576460752303423488⟩, ⟨(-576613243100251 : ℚ) / 1152921504606846976, (-271554252435187 : ℚ) / 576460752303423488⟩, ⟨(455372983438227 : ℚ) / 1152921504606846976, (476344339932431 : ℚ) / 1152921504606846976⟩], ![⟨(915691221448989 : ℚ) / 288230376151711744, (3844404530689303 : ℚ) / 1152921504606846976⟩, ⟨(-249540312439485 : ℚ) / 72057594037927936, (-3783622754402841 : ℚ) / 1152921504606846976⟩, ⟨(2976261573048573 : ℚ) / 1152921504606846976, (395378850453749 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg3Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
