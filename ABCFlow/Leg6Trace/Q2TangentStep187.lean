/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState188
import ABCFlow.Leg6Data.Q2TangentState187
import ABCFlow.Leg6Trace.Q2Step187

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step187 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step187
  inputBox := box187
  outputBox := box188
  tubeBox := ![![⟨(-896606843813937 : ℚ) / 1152921504606846976, (-184822796150557 : ℚ) / 288230376151711744⟩, ⟨(-343691010762673 : ℚ) / 576460752303423488, (-538831085582043 : ℚ) / 1152921504606846976⟩, ⟨(208393793098237 : ℚ) / 288230376151711744, (123910125599099 : ℚ) / 144115188075855872⟩], ![⟨(2335612360401167 : ℚ) / 1152921504606846976, (2934992345383141 : ℚ) / 1152921504606846976⟩, ⟨(900265587901969 : ℚ) / 576460752303423488, (9219661507409 : ℚ) / 4503599627370496⟩, ⟨(-401692465067421 : ℚ) / 144115188075855872, (-645667789938487 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step187_accepted : step187.check = true := by
  apply step187.check_of_parts ABCFlow.Leg6Trace.Q2.step187_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
