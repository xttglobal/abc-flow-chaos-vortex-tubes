/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState12
import ABCFlow.Leg7Data.Q0TangentState11
import ABCFlow.Leg7Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(741810421 : ℚ) / 2251799813685248, (588109264839 : ℚ) / 1152921504606846976⟩, ⟨(-637744100167 : ℚ) / 576460752303423488, (-551244180379 : ℚ) / 576460752303423488⟩, ⟨(350813897267 : ℚ) / 288230376151711744, (1458949319981 : ℚ) / 1152921504606846976⟩], ![⟨(-116657423425069 : ℚ) / 576460752303423488, (-103746256739037 : ℚ) / 576460752303423488⟩, ⟨(-296206351902345 : ℚ) / 1152921504606846976, (-266650197301969 : ℚ) / 1152921504606846976⟩, ⟨(-269094669825647 : ℚ) / 1152921504606846976, (-120060106634567 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg7Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
