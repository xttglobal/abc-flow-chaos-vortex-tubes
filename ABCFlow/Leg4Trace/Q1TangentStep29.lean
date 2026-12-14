/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState30
import ABCFlow.Leg4Data.Q1TangentState29
import ABCFlow.Leg4Trace.Q1Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(6408325658897 : ℚ) / 1152921504606846976, (916308850069 : ℚ) / 144115188075855872⟩, ⟨(-2151104777821 : ℚ) / 1152921504606846976, (-1688142267519 : ℚ) / 1152921504606846976⟩, ⟨(657269794015 : ℚ) / 144115188075855872, (1464415878223 : ℚ) / 288230376151711744⟩], ![⟨(-2713399827643 : ℚ) / 1152921504606846976, (4808358898993 : ℚ) / 1152921504606846976⟩, ⟨(-372296120972943 : ℚ) / 576460752303423488, (-363179579597911 : ℚ) / 576460752303423488⟩, ⟨(-86191189790929 : ℚ) / 144115188075855872, (-675310446144119 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg4Trace.Q1.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
