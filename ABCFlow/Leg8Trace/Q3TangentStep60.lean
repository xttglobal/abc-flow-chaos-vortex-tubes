/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState61
import ABCFlow.Leg8Data.Q3TangentState60
import ABCFlow.Leg8Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(691197089002607 : ℚ) / 1152921504606846976, (185504375668091 : ℚ) / 288230376151711744⟩, ⟨(-85076802810627 : ℚ) / 144115188075855872, (-625635610988867 : ℚ) / 1152921504606846976⟩, ⟨(532644353887603 : ℚ) / 1152921504606846976, (143059024582419 : ℚ) / 288230376151711744⟩], ![⟨(3579678227308407 : ℚ) / 1152921504606846976, (3852001264953231 : ℚ) / 1152921504606846976⟩, ⟨(-1982028036431557 : ℚ) / 576460752303423488, (-918417009802987 : ℚ) / 288230376151711744⟩, ⟨(715904205673127 : ℚ) / 288230376151711744, (1564581524951743 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg8Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
