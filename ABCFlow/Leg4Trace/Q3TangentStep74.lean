/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState75
import ABCFlow.Leg4Data.Q3TangentState74
import ABCFlow.Leg4Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(13973907619115 : ℚ) / 72057594037927936, (63763085643481 : ℚ) / 288230376151711744⟩, ⟨(-64455381677675 : ℚ) / 288230376151711744, (-230373224738951 : ℚ) / 1152921504606846976⟩, ⟨(-2608115178021 : ℚ) / 288230376151711744, (16819534140411 : ℚ) / 576460752303423488⟩], ![⟨(61760848687869 : ℚ) / 72057594037927936, (589388999655453 : ℚ) / 576460752303423488⟩, ⟨(-714614489122975 : ℚ) / 576460752303423488, (-621003842048231 : ℚ) / 576460752303423488⟩, ⟨(368399225448181 : ℚ) / 1152921504606846976, (73861500860741 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg4Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
