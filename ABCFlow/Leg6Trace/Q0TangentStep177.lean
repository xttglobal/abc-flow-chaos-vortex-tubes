/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState178
import ABCFlow.Leg6Data.Q0TangentState177
import ABCFlow.Leg6Trace.Q0Step177

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step177 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step177
  inputBox := box177
  outputBox := box178
  tubeBox := ![![⟨(-50880184745917 : ℚ) / 288230376151711744, (-319747006319 : ℚ) / 2251799813685248⟩, ⟨(110324735181485 : ℚ) / 1152921504606846976, (87380346991401 : ℚ) / 576460752303423488⟩, ⟨(97731182564525 : ℚ) / 288230376151711744, (412268420616425 : ℚ) / 1152921504606846976⟩], ![⟨(610354781034387 : ℚ) / 1152921504606846976, (186995594603205 : ℚ) / 288230376151711744⟩, ⟨(-25727585911067 : ℚ) / 72057594037927936, (-97666038664115 : ℚ) / 576460752303423488⟩, ⟨(-1118055264802201 : ℚ) / 1152921504606846976, (-1019244095722319 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step177_accepted : step177.check = true := by
  apply step177.check_of_parts ABCFlow.Leg6Trace.Q0.step177_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
