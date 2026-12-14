/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState70
import ABCFlow.Leg4Data.Q1TangentState69
import ABCFlow.Leg4Trace.Q1Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(50224845722987 : ℚ) / 144115188075855872, (458699649528851 : ℚ) / 1152921504606846976⟩, ⟨(-445835721109071 : ℚ) / 1152921504606846976, (-391959577631553 : ℚ) / 1152921504606846976⟩, ⟨(224890887718905 : ℚ) / 1152921504606846976, (143518308059201 : ℚ) / 576460752303423488⟩], ![⟨(126627868827103 : ℚ) / 72057594037927936, (1182114656473319 : ℚ) / 576460752303423488⟩, ⟨(-2613317706197521 : ℚ) / 1152921504606846976, (-569099727154157 : ℚ) / 288230376151711744⟩, ⟨(1558888315226833 : ℚ) / 1152921504606846976, (1886757872076655 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg4Trace.Q1.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
