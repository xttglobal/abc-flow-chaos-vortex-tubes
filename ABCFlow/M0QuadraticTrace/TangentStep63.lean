/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState64
import ABCFlow.M0QuadraticData.TangentState63
import ABCFlow.M0QuadraticTrace.Step63

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step63 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(-679917826993363 : ℚ) / 1152921504606846976, (-658584332431373 : ℚ) / 1152921504606846976⟩, ⟨(507365137884485 : ℚ) / 1152921504606846976, (530740099987701 : ℚ) / 1152921504606846976⟩, ⟨(-644042060145985 : ℚ) / 1152921504606846976, (-629292073907685 : ℚ) / 1152921504606846976⟩], ![⟨(3658055339800469 : ℚ) / 1152921504606846976, (1903738009060189 : ℚ) / 576460752303423488⟩, ⟨(-199077229767443 : ℚ) / 72057594037927936, (-3078423776778737 : ℚ) / 1152921504606846976⟩, ⟨(3878832991924119 : ℚ) / 1152921504606846976, (498946851702281 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts M0QuadraticTrace.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
