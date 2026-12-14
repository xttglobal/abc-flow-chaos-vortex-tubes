/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState66
import ABCFlow.Leg4Data.Q2TangentState65
import ABCFlow.Leg4Trace.Q2Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(38334070348711 : ℚ) / 72057594037927936, (41099405132555 : ℚ) / 72057594037927936⟩, ⟨(-156644186620747 : ℚ) / 288230376151711744, (-588590559687181 : ℚ) / 1152921504606846976⟩, ⟨(113757529281961 : ℚ) / 288230376151711744, (501366382823081 : ℚ) / 1152921504606846976⟩], ![⟨(3269592851515307 : ℚ) / 1152921504606846976, (3541246553902845 : ℚ) / 1152921504606846976⟩, ⟨(-3745143158706217 : ℚ) / 1152921504606846976, (-3496577792280585 : ℚ) / 1152921504606846976⟩, ⟨(2750131726090399 : ℚ) / 1152921504606846976, (186628668511655 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg4Trace.Q2.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
