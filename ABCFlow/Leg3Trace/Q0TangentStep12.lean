/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState13
import ABCFlow.Leg3Data.Q0TangentState12
import ABCFlow.Leg3Trace.Q0Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(127541259197 : ℚ) / 288230376151711744, (172239780111 : ℚ) / 288230376151711744⟩, ⟨(-231442431357 : ℚ) / 288230376151711744, (-780972098679 : ℚ) / 1152921504606846976⟩, ⟨(1269911859743 : ℚ) / 1152921504606846976, (667148821223 : ℚ) / 576460752303423488⟩], ![⟨(-210927442849319 : ℚ) / 1152921504606846976, (-185866072122785 : ℚ) / 1152921504606846976⟩, ⟨(-162307149083011 : ℚ) / 576460752303423488, (-148521611143631 : ℚ) / 576460752303423488⟩, ⟨(-288133353404997 : ℚ) / 1152921504606846976, (-259581608330947 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg3Trace.Q0.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
