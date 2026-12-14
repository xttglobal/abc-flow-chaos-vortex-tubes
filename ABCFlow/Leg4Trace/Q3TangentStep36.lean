/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState37
import ABCFlow.Leg4Data.Q3TangentState36
import ABCFlow.Leg4Trace.Q3Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(8518456999551 : ℚ) / 576460752303423488, (19743595820223 : ℚ) / 1152921504606846976⟩, ⟨(-151960911957 : ℚ) / 18014398509481984, (-496797550791 : ℚ) / 72057594037927936⟩, ⟨(3010435879091 : ℚ) / 288230376151711744, (13791983150317 : ℚ) / 1152921504606846976⟩], ![⟨(65971321407839 : ℚ) / 1152921504606846976, (81608635352643 : ℚ) / 1152921504606846976⟩, ⟨(-394034973055553 : ℚ) / 576460752303423488, (-785650014211759 : ℚ) / 1152921504606846976⟩, ⟨(-669290717191971 : ℚ) / 1152921504606846976, (-649639730013957 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg4Trace.Q3.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
