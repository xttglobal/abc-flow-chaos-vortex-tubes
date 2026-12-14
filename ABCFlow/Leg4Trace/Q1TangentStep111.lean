/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState112
import ABCFlow.Leg4Data.Q1TangentState111
import ABCFlow.Leg4Trace.Q1Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(4744909284441 : ℚ) / 1152921504606846976, (12946421601051 : ℚ) / 576460752303423488⟩, ⟨(-184086604258845 : ℚ) / 576460752303423488, (-311510663921259 : ℚ) / 1152921504606846976⟩, ⟨(-54103947326229 : ℚ) / 144115188075855872, (-380604624282269 : ℚ) / 1152921504606846976⟩], ![⟨(112851127452341 : ℚ) / 1152921504606846976, (93886577263261 : ℚ) / 576460752303423488⟩, ⟨(-1278478968691267 : ℚ) / 1152921504606846976, (-266971478417853 : ℚ) / 288230376151711744⟩, ⟨(-370204045392107 : ℚ) / 288230376151711744, (-648956880088349 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg4Trace.Q1.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
