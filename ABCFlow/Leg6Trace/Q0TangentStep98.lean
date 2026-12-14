/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState99
import ABCFlow.Leg6Data.Q0TangentState98
import ABCFlow.Leg6Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-43632896159347 : ℚ) / 1152921504606846976, (-37823967971703 : ℚ) / 1152921504606846976⟩, ⟨(-44576764568685 : ℚ) / 1152921504606846976, (-39352218019331 : ℚ) / 1152921504606846976⟩, ⟨(-88869141826887 : ℚ) / 1152921504606846976, (-86181702334003 : ℚ) / 1152921504606846976⟩], ![⟨(134682636317343 : ℚ) / 1152921504606846976, (40227197930413 : ℚ) / 288230376151711744⟩, ⟨(-1079549585077203 : ℚ) / 1152921504606846976, (-1074667897105819 : ℚ) / 1152921504606846976⟩, ⟨(-221945749525981 : ℚ) / 288230376151711744, (-426532536026313 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg6Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
