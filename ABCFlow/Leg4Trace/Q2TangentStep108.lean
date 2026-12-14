/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState109
import ABCFlow.Leg4Data.Q2TangentState108
import ABCFlow.Leg4Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-61023669075833 : ℚ) / 1152921504606846976, (-8525158757227 : ℚ) / 288230376151711744⟩, ⟨(-551582480223623 : ℚ) / 1152921504606846976, (-236261328896287 : ℚ) / 576460752303423488⟩, ⟨(-609188266686845 : ℚ) / 1152921504606846976, (-264181012894299 : ℚ) / 576460752303423488⟩], ![⟨(-113994799530291 : ℚ) / 1152921504606846976, (-8254630187261 : ℚ) / 576460752303423488⟩, ⟨(-1930315143002703 : ℚ) / 1152921504606846976, (-820514226250631 : ℚ) / 576460752303423488⟩, ⟨(-2072791417006049 : ℚ) / 1152921504606846976, (-1785906185676397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg4Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
