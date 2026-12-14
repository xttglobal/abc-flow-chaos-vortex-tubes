/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState13
import ABCFlow.Leg4Data.Q2TangentState12
import ABCFlow.Leg4Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(478239653103 : ℚ) / 1152921504606846976, (161647352851 : ℚ) / 288230376151711744⟩, ⟨(-436776996687 : ℚ) / 576460752303423488, (-737786074993 : ℚ) / 1152921504606846976⟩, ⟨(1190706030539 : ℚ) / 1152921504606846976, (312748486635 : ℚ) / 288230376151711744⟩], ![⟨(-211263471660471 : ℚ) / 1152921504606846976, (-186335346629925 : ℚ) / 1152921504606846976⟩, ⟨(-324146001766471 : ℚ) / 1152921504606846976, (-296454080384637 : ℚ) / 1152921504606846976⟩, ⟨(-144643948966705 : ℚ) / 576460752303423488, (-260687430112299 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg4Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
