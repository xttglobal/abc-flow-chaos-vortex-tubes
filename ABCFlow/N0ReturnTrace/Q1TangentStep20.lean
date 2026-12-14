/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState21
import ABCFlow.N0ReturnData.Q1TangentState20
import ABCFlow.N0ReturnTrace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2503528935435 : ℚ) / 1152921504606846976, (1420033662555 : ℚ) / 576460752303423488⟩, ⟨(-170891344131 : ℚ) / 576460752303423488, (-40290684771 : ℚ) / 144115188075855872⟩, ⟨(1331245592009 : ℚ) / 576460752303423488, (2923371117503 : ℚ) / 1152921504606846976⟩], ![⟨(-36645017773611 : ℚ) / 576460752303423488, (-7698084146223 : ℚ) / 144115188075855872⟩, ⟨(-67664041894143 : ℚ) / 144115188075855872, (-256772580257999 : ℚ) / 576460752303423488⟩, ⟨(-31621464005353 : ℚ) / 72057594037927936, (-239457556210409 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.N0ReturnTrace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
