/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState178
import ABCFlow.Leg6Data.Q3TangentState177
import ABCFlow.Leg6Trace.Q3Step177

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step177 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step177
  inputBox := box177
  outputBox := box178
  tubeBox := ![![⟨(-101422497300147 : ℚ) / 576460752303423488, (-81528720968343 : ℚ) / 576460752303423488⟩, ⟨(55992384668053 : ℚ) / 576460752303423488, (176547862345979 : ℚ) / 1152921504606846976⟩, ⟨(391228814503257 : ℚ) / 1152921504606846976, (103228809097415 : ℚ) / 288230376151711744⟩], ![⟨(153158078104297 : ℚ) / 288230376151711744, (751069452410405 : ℚ) / 1152921504606846976⟩, ⟨(-105008929104331 : ℚ) / 288230376151711744, (-50450077918861 : ℚ) / 288230376151711744⟩, ⟨(-563391510231207 : ℚ) / 576460752303423488, (-513925450531121 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step177_accepted : step177.check = true := by
  apply step177.check_of_parts ABCFlow.Leg6Trace.Q3.step177_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
