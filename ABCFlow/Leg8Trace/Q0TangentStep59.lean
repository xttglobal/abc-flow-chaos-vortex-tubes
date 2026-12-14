/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState60
import ABCFlow.Leg8Data.Q0TangentState59
import ABCFlow.Leg8Trace.Q0Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(322944640650053 : ℚ) / 576460752303423488, (706070388302031 : ℚ) / 1152921504606846976⟩, ⟨(-79837678353445 : ℚ) / 144115188075855872, (-144119099168879 : ℚ) / 288230376151711744⟩, ⟨(15562624529307 : ℚ) / 36028797018963968, (545745772443251 : ℚ) / 1152921504606846976⟩], ![⟨(830061602640443 : ℚ) / 288230376151711744, (3640978390085315 : ℚ) / 1152921504606846976⟩, ⟨(-1863614935669793 : ℚ) / 576460752303423488, (-3399652485087561 : ℚ) / 1152921504606846976⟩, ⟨(1306546104781559 : ℚ) / 576460752303423488, (2919599179254641 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg8Trace.Q0.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
