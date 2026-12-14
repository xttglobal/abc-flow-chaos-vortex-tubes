/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState101
import ABCFlow.Leg4Data.Q0TangentState100
import ABCFlow.Leg4Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-121844495154761 : ℚ) / 576460752303423488, (-58096945328051 : ℚ) / 288230376151711744⟩, ⟨(-1206690605637311 : ℚ) / 1152921504606846976, (-1144705690305231 : ℚ) / 1152921504606846976⟩, ⟨(-315016999501055 : ℚ) / 288230376151711744, (-301017398927125 : ℚ) / 288230376151711744⟩], ![⟨(-97869746051223 : ℚ) / 144115188075855872, (-90647358852303 : ℚ) / 144115188075855872⟩, ⟨(-4151828183695377 : ℚ) / 1152921504606846976, (-1955846589834553 : ℚ) / 576460752303423488⟩, ⟨(-2113183632597305 : ℚ) / 576460752303423488, (-4010184712821927 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg4Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
