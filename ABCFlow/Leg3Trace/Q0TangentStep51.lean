/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState52
import ABCFlow.Leg3Data.Q0TangentState51
import ABCFlow.Leg3Trace.Q0Step51

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step51 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step51
  inputBox := box51
  outputBox := box52
  tubeBox := ![![⟨(184576659025365 : ℚ) / 1152921504606846976, (215825004595475 : ℚ) / 1152921504606846976⟩, ⟨(-42412938131313 : ℚ) / 288230376151711744, (-142069878718113 : ℚ) / 1152921504606846976⟩, ⟨(67784108758087 : ℚ) / 576460752303423488, (40010293016199 : ℚ) / 288230376151711744⟩], ![⟨(1115802457490265 : ℚ) / 1152921504606846976, (656860650283287 : ℚ) / 576460752303423488⟩, ⟨(-377156115440685 : ℚ) / 288230376151711744, (-1348266132514253 : ℚ) / 1152921504606846976⟩, ⟨(506501443067467 : ℚ) / 1152921504606846976, (350091551130757 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step51_accepted : step51.check = true := by
  apply step51.check_of_parts ABCFlow.Leg3Trace.Q0.step51_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
