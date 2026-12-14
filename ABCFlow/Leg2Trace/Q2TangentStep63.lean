/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState64
import ABCFlow.Leg2Data.Q2TangentState63
import ABCFlow.Leg2Trace.Q2Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(608289128808795 : ℚ) / 1152921504606846976, (637606533084031 : ℚ) / 1152921504606846976⟩, ⟨(-299625321918655 : ℚ) / 576460752303423488, (-576854337112939 : ℚ) / 1152921504606846976⟩, ⟨(112316735151241 : ℚ) / 288230376151711744, (60128193867175 : ℚ) / 144115188075855872⟩], ![⟨(1769460622760675 : ℚ) / 576460752303423488, (3740215040737371 : ℚ) / 1152921504606846976⟩, ⟨(-3926553121514663 : ℚ) / 1152921504606846976, (-3757179304296711 : ℚ) / 1152921504606846976⟩, ⟨(2923552513877403 : ℚ) / 1152921504606846976, (385683185447311 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg2Trace.Q2.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
