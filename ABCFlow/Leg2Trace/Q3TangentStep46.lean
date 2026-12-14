/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState47
import ABCFlow.Leg2Data.Q3TangentState46
import ABCFlow.Leg2Trace.Q3Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(89704392048431 : ℚ) / 1152921504606846976, (26287709294137 : ℚ) / 288230376151711744⟩, ⟨(-73805912397157 : ℚ) / 1152921504606846976, (-30675840608925 : ℚ) / 576460752303423488⟩, ⟨(62799990271055 : ℚ) / 1152921504606846976, (74262400845795 : ℚ) / 1152921504606846976⟩], ![⟨(250730363501191 : ℚ) / 576460752303423488, (297019598125795 : ℚ) / 576460752303423488⟩, ⟨(-981104553954351 : ℚ) / 1152921504606846976, (-231865673437103 : ℚ) / 288230376151711744⟩, ⟨(-143069363004561 : ℚ) / 1152921504606846976, (-10411466858137 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg2Trace.Q3.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
