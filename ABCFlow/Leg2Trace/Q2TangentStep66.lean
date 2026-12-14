/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState67
import ABCFlow.Leg2Data.Q2TangentState66
import ABCFlow.Leg2Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(235390763310803 : ℚ) / 576460752303423488, (524767867681857 : ℚ) / 1152921504606846976⟩, ⟨(-62965179795837 : ℚ) / 144115188075855872, (-226713355006739 : ℚ) / 576460752303423488⟩, ⟨(150973550859389 : ℚ) / 576460752303423488, (359738126387517 : ℚ) / 1152921504606846976⟩], ![⟨(332143957049251 : ℚ) / 144115188075855872, (752011923850823 : ℚ) / 288230376151711744⟩, ⟨(-1631545373357121 : ℚ) / 576460752303423488, (-2919496037704209 : ℚ) / 1152921504606846976⟩, ⟨(2117582978754149 : ℚ) / 1152921504606846976, (1223449480365287 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg2Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
