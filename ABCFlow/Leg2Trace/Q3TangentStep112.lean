/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState113
import ABCFlow.Leg2Data.Q3TangentState112
import ABCFlow.Leg2Trace.Q3Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(23665664124419 : ℚ) / 576460752303423488, (8021907980477 : ℚ) / 144115188075855872⟩, ⟨(-110424113283033 : ℚ) / 576460752303423488, (-181315333084197 : ℚ) / 1152921504606846976⟩, ⟨(-150936653411415 : ℚ) / 576460752303423488, (-17136469681899 : ℚ) / 72057594037927936⟩], ![⟨(295327574756859 : ℚ) / 1152921504606846976, (45716364895329 : ℚ) / 144115188075855872⟩, ⟨(-848344433847445 : ℚ) / 1152921504606846976, (-338945182128171 : ℚ) / 576460752303423488⟩, ⟨(-595490177535053 : ℚ) / 576460752303423488, (-1087250765546803 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg2Trace.Q3.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
