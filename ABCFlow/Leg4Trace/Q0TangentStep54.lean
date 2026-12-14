/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState55
import ABCFlow.Leg4Data.Q0TangentState54
import ABCFlow.Leg4Trace.Q0Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(34959110398037 : ℚ) / 144115188075855872, (325227586296603 : ℚ) / 1152921504606846976⟩, ⟨(-67332300405889 : ℚ) / 288230376151711744, (-28417764645371 : ℚ) / 144115188075855872⟩, ⟨(106518868327723 : ℚ) / 576460752303423488, (124947572883155 : ℚ) / 576460752303423488⟩], ![⟨(1488470941269183 : ℚ) / 1152921504606846976, (871051548955579 : ℚ) / 576460752303423488⟩, ⟨(-1868799956300577 : ℚ) / 1152921504606846976, (-1645393966894407 : ℚ) / 1152921504606846976⟩, ⟨(115026971941149 : ℚ) / 144115188075855872, (582393913252435 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.Leg4Trace.Q0.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
