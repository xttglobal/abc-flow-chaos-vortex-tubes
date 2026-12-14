/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState43
import ABCFlow.Leg6Data.Q1TangentState42
import ABCFlow.Leg6Trace.Q1Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(13786352428783 : ℚ) / 1152921504606846976, (14764233954241 : ℚ) / 1152921504606846976⟩, ⟨(-23825597924535 : ℚ) / 1152921504606846976, (-11487044718227 : ℚ) / 576460752303423488⟩, ⟨(6910877178007 : ℚ) / 1152921504606846976, (4395050838639 : ℚ) / 576460752303423488⟩], ![⟨(161357169459461 : ℚ) / 1152921504606846976, (5504909390535 : ℚ) / 36028797018963968⟩, ⟨(44379372880879 : ℚ) / 288230376151711744, (241162708319437 : ℚ) / 1152921504606846976⟩, ⟨(144977163144679 : ℚ) / 288230376151711744, (623268673300383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg6Trace.Q1.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
