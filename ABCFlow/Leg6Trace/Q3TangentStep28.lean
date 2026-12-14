/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState29
import ABCFlow.Leg6Data.Q3TangentState28
import ABCFlow.Leg6Trace.Q3Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(-1070125561741 : ℚ) / 576460752303423488, (907298587821 : ℚ) / 1152921504606846976⟩, ⟨(-42323930683993 : ℚ) / 1152921504606846976, (-10134990081297 : ℚ) / 288230376151711744⟩, ⟨(-9883864091407 : ℚ) / 576460752303423488, (-9062709843857 : ℚ) / 576460752303423488⟩], ![⟨(-153404430453151 : ℚ) / 576460752303423488, (-74024841530401 : ℚ) / 288230376151711744⟩, ⟨(261532261838933 : ℚ) / 288230376151711744, (281216615150093 : ℚ) / 288230376151711744⟩, ⟨(1267877972583073 : ℚ) / 1152921504606846976, (21082674427493 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg6Trace.Q3.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
