/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState98
import ABCFlow.Leg7Data.Q3TangentState97
import ABCFlow.Leg7Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-36179358548013 : ℚ) / 144115188075855872, (-132175248581817 : ℚ) / 576460752303423488⟩, ⟨(-697507696608445 : ℚ) / 576460752303423488, (-1335136466071271 : ℚ) / 1152921504606846976⟩, ⟨(-1448421301576231 : ℚ) / 1152921504606846976, (-172797814464937 : ℚ) / 144115188075855872⟩], ![⟨(-493186353619001 : ℚ) / 576460752303423488, (-909330167207693 : ℚ) / 1152921504606846976⟩, ⟨(-312334741433265 : ℚ) / 72057594037927936, (-4757333222831625 : ℚ) / 1152921504606846976⟩, ⟨(-5035486012407685 : ℚ) / 1152921504606846976, (-4765143738592595 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg7Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
