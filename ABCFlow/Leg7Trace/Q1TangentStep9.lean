/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState10
import ABCFlow.Leg7Data.Q1TangentState9
import ABCFlow.Leg7Trace.Q1Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-418589069 : ℚ) / 18014398509481984, (21971231497 : ℚ) / 144115188075855872⟩, ⟨(-1612250922199 : ℚ) / 1152921504606846976, (-1440030945349 : ℚ) / 1152921504606846976⟩, ⟨(1316471454241 : ℚ) / 1152921504606846976, (1361594335023 : ℚ) / 1152921504606846976⟩], ![⟨(-284037423813689 : ℚ) / 1152921504606846976, (-64495660643529 : ℚ) / 288230376151711744⟩, ⟨(-238893695704027 : ℚ) / 1152921504606846976, (-205082611328001 : ℚ) / 1152921504606846976⟩, ⟨(-211563394293875 : ℚ) / 1152921504606846976, (-91295171601819 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg7Trace.Q1.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
