/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState38
import ABCFlow.Leg2Data.Q0TangentState37
import ABCFlow.Leg2Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(22529788209669 : ℚ) / 1152921504606846976, (6537614355997 : ℚ) / 288230376151711744⟩, ⟨(-3387207169189 : ℚ) / 288230376151711744, (-2776781976377 : ℚ) / 288230376151711744⟩, ⟨(15718856120557 : ℚ) / 1152921504606846976, (18078433428801 : ℚ) / 1152921504606846976⟩], ![⟨(3239333500497 : ℚ) / 36028797018963968, (15694485528815 : ℚ) / 144115188075855872⟩, ⟨(-200396833562859 : ℚ) / 288230376151711744, (-798212873270757 : ℚ) / 1152921504606846976⟩, ⟨(-632682595478641 : ℚ) / 1152921504606846976, (-302609796811773 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg2Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
