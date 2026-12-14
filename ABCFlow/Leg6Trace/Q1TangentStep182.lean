/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState183
import ABCFlow.Leg6Data.Q1TangentState182
import ABCFlow.Leg6Trace.Q1Step182

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step182 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step182
  inputBox := box182
  outputBox := box183
  tubeBox := ![![⟨(-217667955924317 : ℚ) / 576460752303423488, (-350416474281259 : ℚ) / 1152921504606846976⟩, ⟨(-25193778384833 : ℚ) / 144115188075855872, (-216095412911 : ℚ) / 2251799813685248⟩, ⟨(481072385925383 : ℚ) / 1152921504606846976, (560054293114719 : ℚ) / 1152921504606846976⟩], ![⟨(1140300725383883 : ℚ) / 1152921504606846976, (1457125807496095 : ℚ) / 1152921504606846976⟩, ⟨(56764334090071 : ℚ) / 144115188075855872, (194272638004877 : ℚ) / 288230376151711744⟩, ⟨(-862651307556309 : ℚ) / 576460752303423488, (-1393694681531867 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step182_accepted : step182.check = true := by
  apply step182.check_of_parts ABCFlow.Leg6Trace.Q1.step182_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
