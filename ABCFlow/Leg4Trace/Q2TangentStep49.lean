/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState50
import ABCFlow.Leg4Data.Q2TangentState49
import ABCFlow.Leg4Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(63554754808009 : ℚ) / 576460752303423488, (74596344909817 : ℚ) / 576460752303423488⟩, ⟨(-111859734796971 : ℚ) / 1152921504606846976, (-93203166175719 : ℚ) / 1152921504606846976⟩, ⟨(92092599475491 : ℚ) / 1152921504606846976, (109238562862149 : ℚ) / 1152921504606846976⟩], ![⟨(663603954140463 : ℚ) / 1152921504606846976, (393021710312969 : ℚ) / 576460752303423488⟩, ⟨(-270918333857863 : ℚ) / 288230376151711744, (-499642730157431 : ℚ) / 576460752303423488⟩, ⟨(20206287515715 : ℚ) / 288230376151711744, (52513034970211 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg4Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
