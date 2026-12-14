/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState68
import ABCFlow.Leg2Data.Q1TangentState67
import ABCFlow.Leg2Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(104945681084243 : ℚ) / 288230376151711744, (473310168493755 : ℚ) / 1152921504606846976⟩, ⟨(-56967250727255 : ℚ) / 144115188075855872, (-101429941376357 : ℚ) / 288230376151711744⟩, ⟨(245809483639631 : ℚ) / 1152921504606846976, (303992622836011 : ℚ) / 1152921504606846976⟩], ![⟨(2326070176272481 : ℚ) / 1152921504606846976, (2672664164279321 : ℚ) / 1152921504606846976⟩, ⟨(-366667116175895 : ℚ) / 144115188075855872, (-1296319632327669 : ℚ) / 576460752303423488⟩, ⟨(1797939310583339 : ℚ) / 1152921504606846976, (1064988166502897 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg2Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
