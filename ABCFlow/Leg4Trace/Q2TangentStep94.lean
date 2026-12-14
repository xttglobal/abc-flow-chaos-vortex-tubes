/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState95
import ABCFlow.Leg4Data.Q2TangentState94
import ABCFlow.Leg4Trace.Q2Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-40122741668117 : ℚ) / 288230376151711744, (-125423338206535 : ℚ) / 1152921504606846976⟩, ⟨(-514361674773475 : ℚ) / 576460752303423488, (-231853168314399 : ℚ) / 288230376151711744⟩, ⟨(-1058492746255759 : ℚ) / 1152921504606846976, (-960503973022031 : ℚ) / 1152921504606846976⟩], ![⟨(-574553740427283 : ℚ) / 1152921504606846976, (-460971645560759 : ℚ) / 1152921504606846976⟩, ⟨(-1796795591190137 : ℚ) / 576460752303423488, (-1612936642550393 : ℚ) / 576460752303423488⟩, ⟨(-222386678334261 : ℚ) / 72057594037927936, (-3192660730796777 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg4Trace.Q2.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
