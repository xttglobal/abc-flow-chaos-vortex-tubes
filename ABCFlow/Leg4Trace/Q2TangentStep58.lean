/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState59
import ABCFlow.Leg4Data.Q2TangentState58
import ABCFlow.Leg4Trace.Q2Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(60948584086243 : ℚ) / 144115188075855872, (547115071012465 : ℚ) / 1152921504606846976⟩, ⟨(-484634124144813 : ℚ) / 1152921504606846976, (-212508647740989 : ℚ) / 576460752303423488⟩, ⟨(382055188881301 : ℚ) / 1152921504606846976, (430696846348771 : ℚ) / 1152921504606846976⟩], ![⟨(1320781881861813 : ℚ) / 576460752303423488, (2977580157772407 : ℚ) / 1152921504606846976⟩, ⟨(-760698033813179 : ℚ) / 288230376151711744, (-2711120721886585 : ℚ) / 1152921504606846976⟩, ⟨(2026709717077761 : ℚ) / 1152921504606846976, (2347233789704855 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg4Trace.Q2.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
