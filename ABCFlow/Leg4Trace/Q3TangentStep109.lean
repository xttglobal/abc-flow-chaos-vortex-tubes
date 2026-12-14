/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState110
import ABCFlow.Leg4Data.Q3TangentState109
import ABCFlow.Leg4Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-37623710529713 : ℚ) / 1152921504606846976, (-12687933176897 : ℚ) / 1152921504606846976⟩, ⟨(-242440580339745 : ℚ) / 576460752303423488, (-413912796943915 : ℚ) / 1152921504606846976⟩, ⟨(-542676696224617 : ℚ) / 1152921504606846976, (-235732755911719 : ℚ) / 576460752303423488⟩], ![⟨(-8364770384179 : ℚ) / 288230376151711744, (56498762981641 : ℚ) / 1152921504606846976⟩, ⟨(-1705568105433995 : ℚ) / 1152921504606846976, (-90205436512307 : ℚ) / 72057594037927936⟩, ⟨(-930100706742357 : ℚ) / 576460752303423488, (-100426350020869 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg4Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
