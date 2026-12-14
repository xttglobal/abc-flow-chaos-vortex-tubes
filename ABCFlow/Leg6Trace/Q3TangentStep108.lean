/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState109
import ABCFlow.Leg6Data.Q3TangentState108
import ABCFlow.Leg6Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-197494921698441 : ℚ) / 1152921504606846976, (-21027040415403 : ℚ) / 144115188075855872⟩, ⟨(71231685700097 : ℚ) / 1152921504606846976, (97083125908197 : ℚ) / 1152921504606846976⟩, ⟨(-43959843510505 : ℚ) / 288230376151711744, (-156958636117841 : ℚ) / 1152921504606846976⟩], ![⟨(351834430337741 : ℚ) / 576460752303423488, (418043301959455 : ℚ) / 576460752303423488⟩, ⟨(-1347202904651527 : ℚ) / 1152921504606846976, (-1264569981539803 : ℚ) / 1152921504606846976⟩, ⟨(-158340750505555 : ℚ) / 1152921504606846976, (-2440512829731 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg6Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
