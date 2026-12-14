/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState62
import ABCFlow.Leg6Data.Q2TangentState61
import ABCFlow.Leg6Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(-25057815814559 : ℚ) / 288230376151711744, (-5458495768971 : ℚ) / 72057594037927936⟩, ⟨(-132368856206723 : ℚ) / 1152921504606846976, (-59575286243069 : ℚ) / 576460752303423488⟩, ⟨(94463546461799 : ℚ) / 1152921504606846976, (52233839983429 : ℚ) / 576460752303423488⟩], ![⟨(-427066364385419 : ℚ) / 576460752303423488, (-182130465256823 : ℚ) / 288230376151711744⟩, ⟨(-1306860308757955 : ℚ) / 1152921504606846976, (-1166696077770229 : ℚ) / 1152921504606846976⟩, ⟨(1011291196642707 : ℚ) / 1152921504606846976, (1095262981303859 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg6Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
