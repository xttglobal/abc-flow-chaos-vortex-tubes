/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState33
import ABCFlow.N0ReturnData.Q3TangentState32
import ABCFlow.N0ReturnTrace.Q3Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(11806419677907 : ℚ) / 1152921504606846976, (13582477027189 : ℚ) / 1152921504606846976⟩, ⟨(-81122899869 : ℚ) / 18014398509481984, (-1039967698977 : ℚ) / 288230376151711744⟩, ⟨(2246711609463 : ℚ) / 288230376151711744, (631904398007 : ℚ) / 72057594037927936⟩], ![⟨(4013047307995 : ℚ) / 144115188075855872, (21702472708359 : ℚ) / 576460752303423488⟩, ⟨(-195974312649845 : ℚ) / 288230376151711744, (-192922934379973 : ℚ) / 288230376151711744⟩, ⟨(-691769628550337 : ℚ) / 1152921504606846976, (-688873499779709 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.N0ReturnTrace.Q3.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
