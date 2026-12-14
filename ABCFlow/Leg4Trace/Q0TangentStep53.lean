/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState54
import ABCFlow.Leg4Data.Q0TangentState53
import ABCFlow.Leg4Trace.Q0Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(119876988227631 : ℚ) / 576460752303423488, (17492354348067 : ℚ) / 72057594037927936⟩, ⟨(-113765799522537 : ℚ) / 576460752303423488, (-47801260430743 : ℚ) / 288230376151711744⟩, ⟨(180956766371259 : ℚ) / 1152921504606846976, (213226370386481 : ℚ) / 1152921504606846976⟩], ![⟨(317704999602585 : ℚ) / 288230376151711744, (1493758721222441 : ℚ) / 1152921504606846976⟩, ⟨(-412510990658507 : ℚ) / 288230376151711744, (-730206996825335 : ℚ) / 576460752303423488⟩, ⟨(706391837084577 : ℚ) / 1152921504606846976, (461876518274903 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg4Trace.Q0.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
