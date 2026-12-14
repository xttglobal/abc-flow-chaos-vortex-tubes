/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState65
import ABCFlow.Leg6Data.Q1TangentState64
import ABCFlow.Leg6Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(-63870353808817 : ℚ) / 576460752303423488, (-59134962026821 : ℚ) / 576460752303423488⟩, ⟨(-158014938238129 : ℚ) / 1152921504606846976, (-149191391129951 : ℚ) / 1152921504606846976⟩, ⟨(114261791734027 : ℚ) / 1152921504606846976, (119550248161993 : ℚ) / 1152921504606846976⟩], ![⟨(-1121150577356383 : ℚ) / 1152921504606846976, (-1026984508173307 : ℚ) / 1152921504606846976⟩, ⟨(-792436048595001 : ℚ) / 576460752303423488, (-1487135062617251 : ℚ) / 1152921504606846976⟩, ⟨(288593751204273 : ℚ) / 288230376151711744, (595344378285105 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg6Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
