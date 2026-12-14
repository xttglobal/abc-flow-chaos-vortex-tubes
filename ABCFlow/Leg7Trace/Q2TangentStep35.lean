/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState36
import ABCFlow.Leg7Data.Q2TangentState35
import ABCFlow.Leg7Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(8746930708513 : ℚ) / 576460752303423488, (10099047105425 : ℚ) / 576460752303423488⟩, ⟨(-4536951532025 : ℚ) / 576460752303423488, (-3693970493559 : ℚ) / 576460752303423488⟩, ⟨(12539198615053 : ℚ) / 1152921504606846976, (3561346509019 : ℚ) / 288230376151711744⟩], ![⟨(32132104847665 : ℚ) / 576460752303423488, (9955306497839 : ℚ) / 144115188075855872⟩, ⟨(-871753755909445 : ℚ) / 1152921504606846976, (-862465306607031 : ℚ) / 1152921504606846976⟩, ⟨(-187836279066551 : ℚ) / 288230376151711744, (-739052356407039 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg7Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
