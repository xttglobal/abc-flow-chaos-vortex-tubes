/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState130
import ABCFlow.Leg6Data.Q3TangentState129
import ABCFlow.Leg6Trace.Q3Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(-682333732840013 : ℚ) / 1152921504606846976, (-599023826587427 : ℚ) / 1152921504606846976⟩, ⟨(558801589294055 : ℚ) / 1152921504606846976, (635701184008531 : ℚ) / 1152921504606846976⟩, ⟨(-90988110929615 : ℚ) / 288230376151711744, (-134859548522871 : ℚ) / 576460752303423488⟩], ![⟨(1175768603107899 : ℚ) / 576460752303423488, (21696286579521 : ℚ) / 9007199254740992⟩, ⟨(-3197036215133611 : ℚ) / 1152921504606846976, (-2774820171425191 : ℚ) / 1152921504606846976⟩, ⟨(1834498552145265 : ℚ) / 1152921504606846976, (279092607320939 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg6Trace.Q3.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
