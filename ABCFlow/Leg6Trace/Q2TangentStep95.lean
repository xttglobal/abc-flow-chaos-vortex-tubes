/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState96
import ABCFlow.Leg6Data.Q2TangentState95
import ABCFlow.Leg6Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-29030660600405 : ℚ) / 1152921504606846976, (-3193956810353 : ℚ) / 144115188075855872⟩, ⟨(-27480863522011 : ℚ) / 576460752303423488, (-26061423331415 : ℚ) / 576460752303423488⟩, ⟨(-81833147848847 : ℚ) / 1152921504606846976, (-39819112573537 : ℚ) / 576460752303423488⟩], ![⟨(19599879017585 : ℚ) / 288230376151711744, (95649584673315 : ℚ) / 1152921504606846976⟩, ⟨(-67197418617665 : ℚ) / 72057594037927936, (-1064674297069393 : ℚ) / 1152921504606846976⟩, ⟨(-472111002078257 : ℚ) / 576460752303423488, (-232838381132963 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg6Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
