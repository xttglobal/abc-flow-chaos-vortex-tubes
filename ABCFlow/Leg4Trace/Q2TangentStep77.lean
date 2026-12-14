/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState78
import ABCFlow.Leg4Data.Q2TangentState77
import ABCFlow.Leg4Trace.Q2Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(169115893597801 : ℚ) / 1152921504606846976, (188066878491483 : ℚ) / 1152921504606846976⟩, ⟨(-211479851288211 : ℚ) / 1152921504606846976, (-100491117421831 : ℚ) / 576460752303423488⟩, ⟨(-113610360143215 : ℚ) / 1152921504606846976, (-39297349302577 : ℚ) / 576460752303423488⟩], ![⟨(164937550969883 : ℚ) / 288230376151711744, (48492166014985 : ℚ) / 72057594037927936⟩, ⟨(-133959196476613 : ℚ) / 144115188075855872, (-976349023664191 : ℚ) / 1152921504606846976⟩, ⟨(-112604997544637 : ℚ) / 1152921504606846976, (51188322723153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.Leg4Trace.Q2.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
