/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState161
import ABCFlow.Leg6Data.Q0TangentState160
import ABCFlow.Leg6Trace.Q0Step160

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step160 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step160
  inputBox := box160
  outputBox := box161
  tubeBox := ![![⟨(86565157879309 : ℚ) / 288230376151711744, (95317797885561 : ℚ) / 288230376151711744⟩, ⟨(1679748203041973 : ℚ) / 1152921504606846976, (1830980557855857 : ℚ) / 1152921504606846976⟩, ⟨(1786315209036239 : ℚ) / 1152921504606846976, (1934004538580253 : ℚ) / 1152921504606846976⟩], ![⟨(-809024125743117 : ℚ) / 1152921504606846976, (-339598734118837 : ℚ) / 576460752303423488⟩, ⟨(-2298603530490785 : ℚ) / 576460752303423488, (-2081775157588527 : ℚ) / 576460752303423488⟩, ⟨(-2295029132940711 : ℚ) / 576460752303423488, (-2084255202342223 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step160_accepted : step160.check = true := by
  apply step160.check_of_parts ABCFlow.Leg6Trace.Q0.step160_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
