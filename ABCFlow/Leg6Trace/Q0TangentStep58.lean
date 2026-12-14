/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState59
import ABCFlow.Leg6Data.Q0TangentState58
import ABCFlow.Leg6Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(-62999758336369 : ℚ) / 1152921504606846976, (-3239609365287 : ℚ) / 72057594037927936⟩, ⟨(-94240391485433 : ℚ) / 1152921504606846976, (-82543704065517 : ℚ) / 1152921504606846976⟩, ⟨(66519799751849 : ℚ) / 1152921504606846976, (75710873792545 : ℚ) / 1152921504606846976⟩], ![⟨(-493762496451599 : ℚ) / 1152921504606846976, (-192888660794825 : ℚ) / 576460752303423488⟩, ⟨(-451781695523793 : ℚ) / 576460752303423488, (-194586326443041 : ℚ) / 288230376151711744⟩, ⟨(390861284898783 : ℚ) / 576460752303423488, (857889923684785 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg6Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
