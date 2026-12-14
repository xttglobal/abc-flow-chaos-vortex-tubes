/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState184
import ABCFlow.Leg6Data.Q2TangentState183
import ABCFlow.Leg6Trace.Q2Step183

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step183 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step183
  inputBox := box183
  outputBox := box184
  tubeBox := ![![⟨(-505773978664641 : ℚ) / 1152921504606846976, (-203919605514435 : ℚ) / 576460752303423488⟩, ⟨(-282428169419789 : ℚ) / 1152921504606846976, (-5653115591811 : ℚ) / 36028797018963968⟩, ⟨(264110229518295 : ℚ) / 576460752303423488, (623061092443997 : ℚ) / 1152921504606846976⟩], ![⟨(1315681355466389 : ℚ) / 1152921504606846976, (841461657584207 : ℚ) / 576460752303423488⟩, ⟨(673681783662973 : ℚ) / 1152921504606846976, (32511554473429 : ℚ) / 36028797018963968⟩, ⟨(-1952009285957083 : ℚ) / 1152921504606846976, (-1561237648039939 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step183_accepted : step183.check = true := by
  apply step183.check_of_parts ABCFlow.Leg6Trace.Q2.step183_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
