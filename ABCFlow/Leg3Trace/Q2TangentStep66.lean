/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState67
import ABCFlow.Leg3Data.Q2TangentState66
import ABCFlow.Leg3Trace.Q2Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(450575300625247 : ℚ) / 1152921504606846976, (3918813647329 : ℚ) / 9007199254740992⟩, ⟨(-481541843539169 : ℚ) / 1152921504606846976, (-217045195075515 : ℚ) / 576460752303423488⟩, ⟨(73061835339425 : ℚ) / 288230376151711744, (86686486943229 : ℚ) / 288230376151711744⟩], ![⟨(1342907466658659 : ℚ) / 576460752303423488, (3035774675847361 : ℚ) / 1152921504606846976⟩, ⟨(-1644295493976245 : ℚ) / 576460752303423488, (-2946555209094695 : ℚ) / 1152921504606846976⟩, ⟨(2150684928154453 : ℚ) / 1152921504606846976, (2478173952503935 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg3Trace.Q2.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
