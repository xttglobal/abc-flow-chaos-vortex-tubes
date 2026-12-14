/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState28
import ABCFlow.M0QuadraticData.TangentState27
import ABCFlow.M0QuadraticTrace.Step27

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step27 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(-5907568696031 : ℚ) / 1152921504606846976, (-646934953807 : ℚ) / 144115188075855872⟩, ⟨(1141039130745 : ℚ) / 1152921504606846976, (1459154110287 : ℚ) / 1152921504606846976⟩, ⟨(-2461092731835 : ℚ) / 576460752303423488, (-2212491983717 : ℚ) / 576460752303423488⟩], ![⟨(29697576809327 : ℚ) / 576460752303423488, (30533150331677 : ℚ) / 576460752303423488⟩, ⟨(42187968431517 : ℚ) / 72057594037927936, (347574969991575 : ℚ) / 576460752303423488⟩, ⟨(170288467890175 : ℚ) / 288230376151711744, (88139494579109 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts M0QuadraticTrace.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
