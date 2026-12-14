/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState24
import ABCFlow.Leg3Data.Q0TangentState23
import ABCFlow.Leg3Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(789050230273 : ℚ) / 288230376151711744, (3576880190383 : ℚ) / 1152921504606846976⟩, ⟨(-246568592653 : ℚ) / 576460752303423488, (-391982990049 : ℚ) / 1152921504606846976⟩, ⟨(765724238599 : ℚ) / 288230376151711744, (3375163522523 : ℚ) / 1152921504606846976⟩], ![⟨(-11040191906203 : ℚ) / 288230376151711744, (-17586307188267 : ℚ) / 576460752303423488⟩, ⟨(-621237329907963 : ℚ) / 1152921504606846976, (-74285163745973 : ℚ) / 144115188075855872⟩, ⟨(-581364079191277 : ℚ) / 1152921504606846976, (-555995323495357 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg3Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
