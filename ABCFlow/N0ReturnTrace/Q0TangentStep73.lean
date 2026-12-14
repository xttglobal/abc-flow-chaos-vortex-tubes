/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState74
import ABCFlow.N0ReturnData.Q0TangentState73
import ABCFlow.N0ReturnTrace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(224384784811135 : ℚ) / 1152921504606846976, (254743093878733 : ℚ) / 1152921504606846976⟩, ⟨(-256580393420795 : ℚ) / 1152921504606846976, (-230899166439135 : ℚ) / 1152921504606846976⟩, ⟨(-30219429659369 : ℚ) / 1152921504606846976, (13460613801893 : ℚ) / 1152921504606846976⟩], ![⟨(976771802424613 : ℚ) / 1152921504606846976, (1161565135266737 : ℚ) / 1152921504606846976⟩, ⟨(-358191188470381 : ℚ) / 288230376151711744, (-156744282722169 : ℚ) / 144115188075855872⟩, ⟨(72719321614749 : ℚ) / 288230376151711744, (255341022213875 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.N0ReturnTrace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
