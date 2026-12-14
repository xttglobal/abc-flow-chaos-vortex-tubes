/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState46
import ABCFlow.Leg7Data.Q0TangentState45
import ABCFlow.Leg7Trace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(19661601900691 : ℚ) / 288230376151711744, (92069693042253 : ℚ) / 1152921504606846976⟩, ⟨(-61399927189429 : ℚ) / 1152921504606846976, (-12747866116275 : ℚ) / 288230376151711744⟩, ⟨(6743702374865 : ℚ) / 144115188075855872, (31812155807589 : ℚ) / 576460752303423488⟩], ![⟨(194793274248981 : ℚ) / 576460752303423488, (462020240417087 : ℚ) / 1152921504606846976⟩, ⟨(-972982397220709 : ℚ) / 1152921504606846976, (-940203174226797 : ℚ) / 1152921504606846976⟩, ⟨(-86914557235327 : ℚ) / 288230376151711744, (-262891463310903 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg7Trace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
