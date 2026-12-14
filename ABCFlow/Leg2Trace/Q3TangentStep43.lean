/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState44
import ABCFlow.Leg2Data.Q3TangentState43
import ABCFlow.Leg2Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(56012860471541 : ℚ) / 1152921504606846976, (16379118159113 : ℚ) / 288230376151711744⟩, ⟨(-5297834863797 : ℚ) / 144115188075855872, (-35136089528953 : ℚ) / 1152921504606846976⟩, ⟨(9615169093709 : ℚ) / 288230376151711744, (5652535525131 : ℚ) / 144115188075855872⟩], ![⟨(302796484333075 : ℚ) / 1152921504606846976, (22473433727413 : ℚ) / 72057594037927936⟩, ⟨(-860546211403353 : ℚ) / 1152921504606846976, (-419308750435805 : ℚ) / 576460752303423488⟩, ⟨(-377874237544345 : ℚ) / 1152921504606846976, (-77286397699187 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg2Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
