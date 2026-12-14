/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState53
import ABCFlow.Leg8Data.Q3TangentState52
import ABCFlow.Leg8Trace.Q3Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(65642523897559 : ℚ) / 288230376151711744, (76559985074653 : ℚ) / 288230376151711744⟩, ⟨(-245168914877149 : ℚ) / 1152921504606846976, (-102978751350075 : ℚ) / 576460752303423488⟩, ⟨(97108149449445 : ℚ) / 576460752303423488, (28573551044293 : ℚ) / 144115188075855872⟩], ![⟨(83498506808193 : ℚ) / 72057594037927936, (1568114503624709 : ℚ) / 1152921504606846976⟩, ⟨(-1728072796104591 : ℚ) / 1152921504606846976, (-1532290413627125 : ℚ) / 1152921504606846976⟩, ⟨(708271363366379 : ℚ) / 1152921504606846976, (931674481127273 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg8Trace.Q3.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
