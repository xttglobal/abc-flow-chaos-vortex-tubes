/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState189
import ABCFlow.Leg6Data.Q2TangentState188
import ABCFlow.Leg6Trace.Q2Step188

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step188 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step188
  inputBox := box188
  outputBox := box189
  tubeBox := ![![⟨(-113652286661349 : ℚ) / 144115188075855872, (-26526210238949 : ℚ) / 36028797018963968⟩, ⟨(-699285264169197 : ℚ) / 1152921504606846976, (-323714345656761 : ℚ) / 576460752303423488⟩, ⟨(468780223977867 : ℚ) / 576460752303423488, (501415911405101 : ℚ) / 576460752303423488⟩], ![⟨(2681930027240345 : ℚ) / 1152921504606846976, (2975720487807187 : ℚ) / 1152921504606846976⟩, ⟨(537446682139943 : ℚ) / 288230376151711744, (1199349323816277 : ℚ) / 576460752303423488⟩, ⟨(-3252685725484609 : ℚ) / 1152921504606846976, (-2930359769611099 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step188_accepted : step188.check = true := by
  apply step188.check_of_parts ABCFlow.Leg6Trace.Q2.step188_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
