/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState66
import ABCFlow.Leg2Data.Q0TangentState65
import ABCFlow.Leg2Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(64930411870487 : ℚ) / 144115188075855872, (285211213977741 : ℚ) / 576460752303423488⟩, ⟨(-68090298538207 : ℚ) / 144115188075855872, (-498512256205017 : ℚ) / 1152921504606846976⟩, ⟨(354997476900155 : ℚ) / 1152921504606846976, (408639698852129 : ℚ) / 1152921504606846976⟩], ![⟨(738192702541709 : ℚ) / 288230376151711744, (1642332118438009 : ℚ) / 576460752303423488⟩, ⟨(-1762633863244059 : ℚ) / 576460752303423488, (-802078054704593 : ℚ) / 288230376151711744⟩, ⟨(2402739070969055 : ℚ) / 1152921504606846976, (1351563250554989 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg2Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
