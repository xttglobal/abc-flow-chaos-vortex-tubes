/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState121
import ABCFlow.Leg7Data.Q1TangentState120
import ABCFlow.Leg7Trace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(212068218892099 : ℚ) / 1152921504606846976, (63599278449627 : ℚ) / 288230376151711744⟩, ⟨(3562626274935 : ℚ) / 288230376151711744, (16957611729079 : ℚ) / 288230376151711744⟩, ⟨(-368635294312521 : ℚ) / 1152921504606846976, (-335339760949191 : ℚ) / 1152921504606846976⟩], ![⟨(461381956692779 : ℚ) / 576460752303423488, (557982000502957 : ℚ) / 576460752303423488⟩, ⟨(177494559588631 : ℚ) / 1152921504606846976, (411409635383397 : ℚ) / 1152921504606846976⟩, ⟨(-1511572904602149 : ℚ) / 1152921504606846976, (-333194392934595 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg7Trace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
