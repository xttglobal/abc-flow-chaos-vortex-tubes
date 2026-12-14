/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState79
import ABCFlow.Leg3Data.Q0TangentState78
import ABCFlow.Leg3Trace.Q0Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(16232243453997 : ℚ) / 144115188075855872, (71238910594801 : ℚ) / 576460752303423488⟩, ⟨(-192286012491563 : ℚ) / 1152921504606846976, (-5818180607669 : ℚ) / 36028797018963968⟩, ⟨(-21329957088971 : ℚ) / 144115188075855872, (-70760716521001 : ℚ) / 576460752303423488⟩], ![⟨(260023530829443 : ℚ) / 576460752303423488, (605582303758637 : ℚ) / 1152921504606846976⟩, ⟨(-253845001985359 : ℚ) / 288230376151711744, (-976278917501201 : ℚ) / 1152921504606846976⟩, ⟨(-113023992359433 : ℚ) / 288230376151711744, (-76066524661285 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg3Trace.Q0.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
