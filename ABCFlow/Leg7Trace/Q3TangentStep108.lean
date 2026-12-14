/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState109
import ABCFlow.Leg7Data.Q3TangentState108
import ABCFlow.Leg7Trace.Q3Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-52831829680835 : ℚ) / 1152921504606846976, (-11838882732537 : ℚ) / 576460752303423488⟩, ⟨(-555126359279749 : ℚ) / 1152921504606846976, (-474248038345091 : ℚ) / 1152921504606846976⟩, ⟨(-616511065992225 : ℚ) / 1152921504606846976, (-66713709560439 : ℚ) / 144115188075855872⟩], ![⟨(-15003582371409 : ℚ) / 288230376151711744, (48208109789607 : ℚ) / 1152921504606846976⟩, ⟨(-1004791426925291 : ℚ) / 576460752303423488, (-1704651107915147 : ℚ) / 1152921504606846976⟩, ⟨(-538917626641221 : ℚ) / 288230376151711744, (-927868194113021 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg7Trace.Q3.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
