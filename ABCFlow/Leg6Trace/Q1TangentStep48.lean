/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState49
import ABCFlow.Leg6Data.Q1TangentState48
import ABCFlow.Leg6Trace.Q1Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(2489295127913 : ℚ) / 1152921504606846976, (5165495909255 : ℚ) / 1152921504606846976⟩, ⟨(-14036512868523 : ℚ) / 576460752303423488, (-26121638206349 : ℚ) / 1152921504606846976⟩, ⟨(18011382085965 : ℚ) / 1152921504606846976, (20365654860721 : ℚ) / 1152921504606846976⟩], ![⟨(30492016461747 : ℚ) / 288230376151711744, (71519251842367 : ℚ) / 576460752303423488⟩, ⟨(-104527878741197 : ℚ) / 1152921504606846976, (-28944712933253 : ℚ) / 576460752303423488⟩, ⟨(485154470490623 : ℚ) / 1152921504606846976, (246543904179649 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg6Trace.Q1.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
