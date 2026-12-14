/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState40
import ABCFlow.Leg4Data.Q2TangentState39
import ABCFlow.Leg4Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(26615906272701 : ℚ) / 1152921504606846976, (30987750119269 : ℚ) / 1152921504606846976⟩, ⟨(-17471466667197 : ℚ) / 1152921504606846976, (-14399932130407 : ℚ) / 1152921504606846976⟩, ⟨(9158868589347 : ℚ) / 576460752303423488, (10629175918513 : ℚ) / 576460752303423488⟩], ![⟨(29741035666197 : ℚ) / 288230376151711744, (143316616676181 : ℚ) / 1152921504606846976⟩, ⟨(-785148231132969 : ℚ) / 1152921504606846976, (-782842170213611 : ℚ) / 1152921504606846976⟩, ⟨(-298069559793391 : ℚ) / 576460752303423488, (-140228173851303 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg4Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
