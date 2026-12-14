/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState111
import ABCFlow.Leg3Data.Q0TangentState110
import ABCFlow.Leg3Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(199032426307 : ℚ) / 18014398509481984, (7544277938367 : ℚ) / 288230376151711744⟩, ⟨(-288079173926543 : ℚ) / 1152921504606846976, (-243382092664567 : ℚ) / 1152921504606846976⟩, ⟨(-86270749491249 : ℚ) / 288230376151711744, (-152553724011943 : ℚ) / 576460752303423488⟩], ![⟨(161811552770939 : ℚ) / 1152921504606846976, (116796744353611 : ℚ) / 576460752303423488⟩, ⟨(-584714299289305 : ℚ) / 576460752303423488, (-975178443953841 : ℚ) / 1152921504606846976⟩, ⟨(-346320558310539 : ℚ) / 288230376151711744, (-38301089570233 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg3Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
