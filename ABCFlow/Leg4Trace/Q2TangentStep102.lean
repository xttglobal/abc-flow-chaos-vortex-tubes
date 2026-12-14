/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState103
import ABCFlow.Leg4Data.Q2TangentState102
import ABCFlow.Leg4Trace.Q2Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-27256253952693 : ℚ) / 144115188075855872, (-6026171735865 : ℚ) / 36028797018963968⟩, ⟨(-1080064573877067 : ℚ) / 1152921504606846976, (-980876232612677 : ℚ) / 1152921504606846976⟩, ⟨(-571629542690143 : ℚ) / 576460752303423488, (-1045718752105689 : ℚ) / 1152921504606846976⟩], ![⟨(-170248911032493 : ℚ) / 288230376151711744, (-289455769596723 : ℚ) / 576460752303423488⟩, ⟨(-234843928546565 : ℚ) / 72057594037927936, (-847628124029007 : ℚ) / 288230376151711744⟩, ⟨(-1938480856094607 : ℚ) / 576460752303423488, (-3519439424964467 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg4Trace.Q2.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
