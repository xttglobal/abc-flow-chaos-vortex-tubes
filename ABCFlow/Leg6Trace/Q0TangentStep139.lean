/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState140
import ABCFlow.Leg6Data.Q0TangentState139
import ABCFlow.Leg6Trace.Q0Step139

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step139 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step139
  inputBox := box139
  outputBox := box140
  tubeBox := ![![⟨(-253503418651717 : ℚ) / 1152921504606846976, (-231177919228843 : ℚ) / 1152921504606846976⟩, ⟨(335976458219435 : ℚ) / 1152921504606846976, (22114585021063 : ℚ) / 72057594037927936⟩, ⟨(296584305865141 : ℚ) / 1152921504606846976, (87672208092051 : ℚ) / 288230376151711744⟩], ![⟨(503510470072081 : ℚ) / 1152921504606846976, (617034471761369 : ℚ) / 1152921504606846976⟩, ⟨(-623642634509393 : ℚ) / 576460752303423488, (-596050732545755 : ℚ) / 576460752303423488⟩, ⟨(-238582094223001 : ℚ) / 576460752303423488, (-292639198239863 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step139_accepted : step139.check = true := by
  apply step139.check_of_parts ABCFlow.Leg6Trace.Q0.step139_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
