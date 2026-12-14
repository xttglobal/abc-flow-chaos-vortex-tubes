/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState32
import ABCFlow.Leg2Data.Q3TangentState31
import ABCFlow.Leg2Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(4785950150461 : ℚ) / 576460752303423488, (10990703669837 : ℚ) / 1152921504606846976⟩, ⟨(-3875132001501 : ℚ) / 1152921504606846976, (-3084255939491 : ℚ) / 1152921504606846976⟩, ⟨(7463841904325 : ℚ) / 1152921504606846976, (8365498235621 : ℚ) / 1152921504606846976⟩], ![⟨(5502260105077 : ℚ) / 288230376151711744, (2010763938229 : ℚ) / 72057594037927936⟩, ⟨(-387094920543501 : ℚ) / 576460752303423488, (-379869204472457 : ℚ) / 576460752303423488⟩, ⟨(-5416040293535 : ℚ) / 9007199254740992, (-343213200357263 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg2Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
