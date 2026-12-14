/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState30
import ABCFlow.Leg4Data.Q3TangentState29
import ABCFlow.Leg4Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(6404715885613 : ℚ) / 1152921504606846976, (3663047549161 : ℚ) / 576460752303423488⟩, ⟨(-2148043533657 : ℚ) / 1152921504606846976, (-842882130579 : ℚ) / 576460752303423488⟩, ⟨(5255632040813 : ℚ) / 1152921504606846976, (5854662271695 : ℚ) / 1152921504606846976⟩], ![⟨(-1253279591819 : ℚ) / 576460752303423488, (5041743582025 : ℚ) / 1152921504606846976⟩, ⟨(-372714895243419 : ℚ) / 576460752303423488, (-363558334373765 : ℚ) / 576460752303423488⟩, ⟨(-690163336490313 : ℚ) / 1152921504606846976, (-42243288789403 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg4Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
