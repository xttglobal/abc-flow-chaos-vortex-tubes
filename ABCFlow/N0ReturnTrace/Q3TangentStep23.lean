/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState24
import ABCFlow.N0ReturnData.Q3TangentState23
import ABCFlow.N0ReturnTrace.Q3Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3556326059 : ℚ) / 1125899906842624, (515848754795 : ℚ) / 144115188075855872⟩, ⟨(-567553632603 : ℚ) / 1152921504606846976, (-451252217689 : ℚ) / 1152921504606846976⟩, ⟨(1767380810529 : ℚ) / 576460752303423488, (486871966111 : ℚ) / 144115188075855872⟩], ![⟨(-43684202167619 : ℚ) / 1152921504606846976, (-34641262375129 : ℚ) / 1152921504606846976⟩, ⟨(-155505740033249 : ℚ) / 288230376151711744, (-297479290453261 : ℚ) / 576460752303423488⟩, ⟨(-581701705922417 : ℚ) / 1152921504606846976, (-139072660388381 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.N0ReturnTrace.Q3.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
