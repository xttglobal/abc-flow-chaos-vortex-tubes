/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState37
import ABCFlow.N0ReturnData.Q1TangentState36
import ABCFlow.N0ReturnTrace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(20893327944733 : ℚ) / 1152921504606846976, (6052787978497 : ℚ) / 288230376151711744⟩, ⟨(-11934192890291 : ℚ) / 1152921504606846976, (-2437750700093 : ℚ) / 288230376151711744⟩, ⟨(14754100540205 : ℚ) / 1152921504606846976, (8445826239475 : ℚ) / 576460752303423488⟩], ![⟨(85551216522889 : ℚ) / 1152921504606846976, (52259207263421 : ℚ) / 576460752303423488⟩, ⟨(-800983761474621 : ℚ) / 1152921504606846976, (-796525176611199 : ℚ) / 1152921504606846976⟩, ⟨(-327433871736033 : ℚ) / 576460752303423488, (-632866124476073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.N0ReturnTrace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
