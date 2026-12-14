/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState45
import ABCFlow.Leg8Data.Q3TangentState44
import ABCFlow.Leg8Trace.Q3Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(9298978427575 : ℚ) / 144115188075855872, (43541751564379 : ℚ) / 576460752303423488⟩, ⟨(-57829385762579 : ℚ) / 1152921504606846976, (-47987866920777 : ℚ) / 1152921504606846976⟩, ⟨(51276802149467 : ℚ) / 1152921504606846976, (30211712081633 : ℚ) / 576460752303423488⟩], ![⟨(356803547751987 : ℚ) / 1152921504606846976, (423319073714939 : ℚ) / 1152921504606846976⟩, ⟨(-447609432168131 : ℚ) / 576460752303423488, (-865408379182641 : ℚ) / 1152921504606846976⟩, ⟨(-159699370317309 : ℚ) / 576460752303423488, (-60352351957109 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg8Trace.Q3.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
