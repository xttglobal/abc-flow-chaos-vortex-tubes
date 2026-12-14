/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState151
import ABCFlow.Leg6Data.Q1TangentState150
import ABCFlow.Leg6Trace.Q1Step150

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step150 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step150
  inputBox := box150
  outputBox := box151
  tubeBox := ![![⟨(50876716528387 : ℚ) / 1152921504606846976, (104726636934735 : ℚ) / 1152921504606846976⟩, ⟨(1066281893594705 : ℚ) / 1152921504606846976, (9512057319785 : ℚ) / 9007199254740992⟩, ⟨(574207240917747 : ℚ) / 576460752303423488, (1292295222438125 : ℚ) / 1152921504606846976⟩], ![⟨(-399272141721735 : ℚ) / 1152921504606846976, (-17324661457451 : ℚ) / 72057594037927936⟩, ⟨(-3139940982660569 : ℚ) / 1152921504606846976, (-2731793921107097 : ℚ) / 1152921504606846976⟩, ⟨(-1480901678022549 : ℚ) / 576460752303423488, (-2552960649483523 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step150_accepted : step150.check = true := by
  apply step150.check_of_parts ABCFlow.Leg6Trace.Q1.step150_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
