/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState88
import ABCFlow.Leg6Data.Q0TangentState87
import ABCFlow.Leg6Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(-7361161611917 : ℚ) / 576460752303423488, (-14497492819865 : ℚ) / 1152921504606846976⟩, ⟨(-60368617154039 : ℚ) / 1152921504606846976, (-14979353217039 : ℚ) / 288230376151711744⟩, ⟨(-61961323349583 : ℚ) / 1152921504606846976, (-58309508306941 : ℚ) / 1152921504606846976⟩], ![⟨(-9862325927449 : ℚ) / 576460752303423488, (-186296170363 : ℚ) / 36028797018963968⟩, ⟨(-958026951325601 : ℚ) / 1152921504606846976, (-467264721571179 : ℚ) / 576460752303423488⟩, ⟨(-424437248856933 : ℚ) / 576460752303423488, (-101032659753099 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg6Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
