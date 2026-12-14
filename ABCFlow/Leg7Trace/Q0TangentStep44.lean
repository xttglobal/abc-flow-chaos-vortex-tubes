/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState45
import ABCFlow.Leg7Data.Q0TangentState44
import ABCFlow.Leg7Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(33641577768355 : ℚ) / 576460752303423488, (78696256377409 : ℚ) / 1152921504606846976⟩, ⟨(-12758901535759 : ℚ) / 288230376151711744, (-42350889111247 : ℚ) / 1152921504606846976⟩, ⟨(22943315868217 : ℚ) / 576460752303423488, (3374430097433 : ℚ) / 72057594037927936⟩], ![⟨(41172197365287 : ℚ) / 144115188075855872, (97723863629717 : ℚ) / 288230376151711744⟩, ⟨(-941784105764877 : ℚ) / 1152921504606846976, (-459006587443909 : ℚ) / 576460752303423488⟩, ⟨(-105441223679327 : ℚ) / 288230376151711744, (-347252601017311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg7Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
