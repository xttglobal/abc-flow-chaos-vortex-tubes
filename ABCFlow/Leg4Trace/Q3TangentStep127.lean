/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState128
import ABCFlow.Leg4Data.Q3TangentState127
import ABCFlow.Leg4Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(131657086397629 : ℚ) / 288230376151711744, (617273865073331 : ℚ) / 1152921504606846976⟩, ⟨(195582440427125 : ℚ) / 576460752303423488, (239382475191441 : ℚ) / 576460752303423488⟩, ⟨(-700838612814419 : ℚ) / 1152921504606846976, (-152826746358417 : ℚ) / 288230376151711744⟩], ![⟨(538720383286321 : ℚ) / 288230376151711744, (2568410759253325 : ℚ) / 1152921504606846976⟩, ⟨(421355190240347 : ℚ) / 288230376151711744, (519774487215995 : ℚ) / 288230376151711744⟩, ⟨(-1462498491000223 : ℚ) / 576460752303423488, (-156286361182009 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg4Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
