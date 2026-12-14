/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState71
import ABCFlow.Leg7Data.Q3TangentState70
import ABCFlow.Leg7Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(409136402377901 : ℚ) / 1152921504606846976, (469932787337873 : ℚ) / 1152921504606846976⟩, ⟨(-455731750174847 : ℚ) / 1152921504606846976, (-99488909072815 : ℚ) / 288230376151711744⟩, ⟨(179295387663219 : ℚ) / 1152921504606846976, (124134044344073 : ℚ) / 576460752303423488⟩], ![⟨(1997766381892809 : ℚ) / 1152921504606846976, (2357290230803267 : ℚ) / 1152921504606846976⟩, ⟨(-662666706141899 : ℚ) / 288230376151711744, (-2289916267016761 : ℚ) / 1152921504606846976⟩, ⟨(690466351214981 : ℚ) / 576460752303423488, (435091958286639 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg7Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
