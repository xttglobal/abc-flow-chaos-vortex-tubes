/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState71
import ABCFlow.Leg4Data.Q2TangentState70
import ABCFlow.Leg4Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(177696814054577 : ℚ) / 576460752303423488, (102208029781793 : ℚ) / 288230376151711744⟩, ⟨(-49844543896945 : ℚ) / 144115188075855872, (-86957933346189 : ℚ) / 288230376151711744⟩, ⟨(84920352653307 : ℚ) / 576460752303423488, (3595791995561 : ℚ) / 18014398509481984⟩], ![⟨(1761429170412713 : ℚ) / 1152921504606846976, (1039897019833597 : ℚ) / 576460752303423488⟩, ⟨(-2328593455332415 : ℚ) / 1152921504606846976, (-1004080934997253 : ℚ) / 576460752303423488⟩, ⟨(1277175929138407 : ℚ) / 1152921504606846976, (1595676609858843 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg4Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
