/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState54
import ABCFlow.Leg2Data.Q3TangentState53
import ABCFlow.Leg2Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(269242771636731 : ℚ) / 1152921504606846976, (312670946992541 : ℚ) / 1152921504606846976⟩, ⟨(-63945140215015 : ℚ) / 288230376151711744, (-215955874131345 : ℚ) / 1152921504606846976⟩, ⟨(201175200955399 : ℚ) / 1152921504606846976, (29448374143669 : ℚ) / 144115188075855872⟩], ![⟨(1570135499770653 : ℚ) / 1152921504606846976, (1833993464719565 : ℚ) / 1152921504606846976⟩, ⟨(-244724973584801 : ℚ) / 144115188075855872, (-215790922474083 : ℚ) / 144115188075855872⟩, ⟨(117708907550149 : ℚ) / 144115188075855872, (298208759593563 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg2Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
