/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState114
import ABCFlow.Leg4Data.Q2TangentState113
import ABCFlow.Leg4Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(41137647664053 : ℚ) / 1152921504606846976, (30048573935687 : ℚ) / 576460752303423488⟩, ⟨(-137658274973563 : ℚ) / 576460752303423488, (-114069920036791 : ℚ) / 576460752303423488⟩, ⟨(-44851219966525 : ℚ) / 144115188075855872, (-322699094588805 : ℚ) / 1152921504606846976⟩], ![⟨(59492818778479 : ℚ) / 288230376151711744, (307865817477993 : ℚ) / 1152921504606846976⟩, ⟨(-475652365023237 : ℚ) / 576460752303423488, (-385461821883657 : ℚ) / 576460752303423488⟩, ⟨(-626111910972561 : ℚ) / 576460752303423488, (-140768760299643 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg4Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
