/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState30
import ABCFlow.Leg3Data.Q3TangentState29
import ABCFlow.Leg3Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(1700880649707 : ℚ) / 288230376151711744, (7781691303521 : ℚ) / 1152921504606846976⟩, ⟨(-2273351383747 : ℚ) / 1152921504606846976, (-891164450759 : ℚ) / 576460752303423488⟩, ⟨(5589188398007 : ℚ) / 1152921504606846976, (778042795733 : ℚ) / 144115188075855872⟩], ![⟨(1858391384807 : ℚ) / 576460752303423488, (6124132871649 : ℚ) / 576460752303423488⟩, ⟨(-748262414024677 : ℚ) / 1152921504606846976, (-729451724168457 : ℚ) / 1152921504606846976⟩, ⟨(-85594899207833 : ℚ) / 144115188075855872, (-671011043513679 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg3Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
