/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState45
import ABCFlow.Leg6Data.Q0TangentState44
import ABCFlow.Leg6Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(2786582159967 : ℚ) / 288230376151711744, (12593541213993 : ℚ) / 1152921504606846976⟩, ⟨(-23153045649683 : ℚ) / 1152921504606846976, (-11481639441679 : ℚ) / 576460752303423488⟩, ⟨(5233100803935 : ℚ) / 576460752303423488, (12205718411439 : ℚ) / 1152921504606846976⟩], ![⟨(174567652287603 : ℚ) / 1152921504606846976, (44635545129211 : ℚ) / 288230376151711744⟩, ⟨(77330259932465 : ℚ) / 1152921504606846976, (65122617474181 : ℚ) / 576460752303423488⟩, ⟨(263402256998039 : ℚ) / 576460752303423488, (556868092270615 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg6Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
