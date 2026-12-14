/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState43
import ABCFlow.Leg4Data.Q2TangentState42
import ABCFlow.Leg4Trace.Q2Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(10526286820095 : ℚ) / 288230376151711744, (24603861239087 : ℚ) / 576460752303423488⟩, ⟨(-15406739883735 : ℚ) / 576460752303423488, (-12759947046869 : ℚ) / 576460752303423488⟩, ⟨(28909958743391 : ℚ) / 1152921504606846976, (4239532897011 : ℚ) / 144115188075855872⟩], ![⟨(101570085571987 : ℚ) / 576460752303423488, (242290838105123 : ℚ) / 1152921504606846976⟩, ⟨(-794884546158361 : ℚ) / 1152921504606846976, (-787001438636929 : ℚ) / 1152921504606846976⟩, ⟨(-29655154758711 : ℚ) / 72057594037927936, (-210595022702815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg4Trace.Q2.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
