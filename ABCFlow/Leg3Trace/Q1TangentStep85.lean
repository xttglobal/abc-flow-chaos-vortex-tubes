/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState86
import ABCFlow.Leg3Data.Q1TangentState85
import ABCFlow.Leg3Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(11287976738371 : ℚ) / 288230376151711744, (62173585622667 : ℚ) / 1152921504606846976⟩, ⟨(-371184927514661 : ℚ) / 1152921504606846976, (-327243857733943 : ℚ) / 1152921504606846976⟩, ⟨(-52119625776051 : ℚ) / 144115188075855872, (-185633467814365 : ℚ) / 576460752303423488⟩], ![⟨(13148864409011 : ℚ) / 144115188075855872, (89205286758945 : ℚ) / 576460752303423488⟩, ⟨(-99841011146977 : ℚ) / 72057594037927936, (-1422928629895985 : ℚ) / 1152921504606846976⟩, ⟨(-768559729811011 : ℚ) / 576460752303423488, (-334114584972113 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg3Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
