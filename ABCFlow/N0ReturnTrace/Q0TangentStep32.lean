/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState33
import ABCFlow.N0ReturnData.Q0TangentState32
import ABCFlow.N0ReturnTrace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(5909074057293 : ℚ) / 576460752303423488, (1699577641139 : ℚ) / 144115188075855872⟩, ⟨(-5203017244701 : ℚ) / 1152921504606846976, (-1042210932233 : ℚ) / 288230376151711744⟩, ⟨(2248680672743 : ℚ) / 288230376151711744, (10120014895463 : ℚ) / 1152921504606846976⟩], ![⟨(31669513437099 : ℚ) / 1152921504606846976, (21455550100135 : ℚ) / 576460752303423488⟩, ⟨(-195566828989943 : ℚ) / 288230376151711744, (-385094825400263 : ℚ) / 576460752303423488⟩, ⟨(-690606756688657 : ℚ) / 1152921504606846976, (-171945092743033 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.N0ReturnTrace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
