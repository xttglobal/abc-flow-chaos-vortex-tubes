/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState45
import ABCFlow.Leg6Data.Q2TangentState44
import ABCFlow.Leg6Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(11137118338251 : ℚ) / 1152921504606846976, (6292496609637 : ℚ) / 576460752303423488⟩, ⟨(-23147644011371 : ℚ) / 1152921504606846976, (-11479627505153 : ℚ) / 576460752303423488⟩, ⟨(2617333039945 : ℚ) / 288230376151711744, (12208638363609 : ℚ) / 1152921504606846976⟩], ![⟨(21792443245223 : ℚ) / 144115188075855872, (22282227909577 : ℚ) / 144115188075855872⟩, ⟨(76831851053891 : ℚ) / 1152921504606846976, (129719838858681 : ℚ) / 1152921504606846976⟩, ⟨(526533247667831 : ℚ) / 1152921504606846976, (139130811661621 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg6Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
