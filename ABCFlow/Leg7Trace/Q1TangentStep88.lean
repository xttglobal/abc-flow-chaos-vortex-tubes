/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState89
import ABCFlow.Leg7Data.Q1TangentState88
import ABCFlow.Leg7Trace.Q1Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(843923530467 : ℚ) / 288230376151711744, (32547081754693 : ℚ) / 1152921504606846976⟩, ⟨(-39090568769061 : ℚ) / 72057594037927936, (-547886540595387 : ℚ) / 1152921504606846976⟩, ⟨(-85106104780735 : ℚ) / 144115188075855872, (-605775252884057 : ℚ) / 1152921504606846976⟩], ![⟨(-75088886632011 : ℚ) / 1152921504606846976, (13130541645201 : ℚ) / 576460752303423488⟩, ⟨(-1148122862483025 : ℚ) / 576460752303423488, (-252369883627355 : ℚ) / 144115188075855872⟩, ⟨(-1124246664959581 : ℚ) / 576460752303423488, (-1963039668267813 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg7Trace.Q1.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
