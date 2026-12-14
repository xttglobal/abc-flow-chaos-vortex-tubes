/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState42
import ABCFlow.Leg2Data.Q2TangentState41
import ABCFlow.Leg2Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(20567537749021 : ℚ) / 576460752303423488, (48011285799321 : ℚ) / 1152921504606846976⟩, ⟨(-14580638275445 : ℚ) / 576460752303423488, (-12057791912781 : ℚ) / 576460752303423488⟩, ⟨(28119599840399 : ℚ) / 1152921504606846976, (16431848310111 : ℚ) / 576460752303423488⟩], ![⟨(26817960248255 : ℚ) / 144115188075855872, (15972380057471 : ℚ) / 72057594037927936⟩, ⟨(-824518091754505 : ℚ) / 1152921504606846976, (-814092844940413 : ℚ) / 1152921504606846976⟩, ⟨(-489735547080553 : ℚ) / 1152921504606846976, (-109267403007091 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg2Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
