/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState28
import ABCFlow.Leg4Data.Q0TangentState27
import ABCFlow.Leg4Trace.Q0Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(9627972583 : ℚ) / 2251799813685248, (2808930615005 : ℚ) / 576460752303423488⟩, ⟨(-658869016231 : ℚ) / 576460752303423488, (-509568116419 : ℚ) / 576460752303423488⟩, ⟨(267004748175 : ℚ) / 72057594037927936, (4736054801701 : ℚ) / 1152921504606846976⟩], ![⟨(-16905403506697 : ℚ) / 1152921504606846976, (-9792587632763 : ℚ) / 1152921504606846976⟩, ⟨(-710823002509197 : ℚ) / 1152921504606846976, (-344347452374989 : ℚ) / 576460752303423488⟩, ⟨(-10382944616729 : ℚ) / 18014398509481984, (-645077501613345 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg4Trace.Q0.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
