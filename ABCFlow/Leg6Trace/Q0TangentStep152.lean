/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState153
import ABCFlow.Leg6Data.Q0TangentState152
import ABCFlow.Leg6Trace.Q0Step152

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step152 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step152
  inputBox := box152
  outputBox := box153
  tubeBox := ![![⟨(156574979364531 : ℚ) / 1152921504606846976, (215953652488095 : ℚ) / 1152921504606846976⟩, ⟨(1361333002985091 : ℚ) / 1152921504606846976, (1529666810087127 : ℚ) / 1152921504606846976⟩, ⟨(714710106869027 : ℚ) / 576460752303423488, (398154166463687 : ℚ) / 288230376151711744⟩], ![⟨(-627290952543647 : ℚ) / 1152921504606846976, (-496378983883807 : ℚ) / 1152921504606846976⟩, ⟨(-3881210541556387 : ℚ) / 1152921504606846976, (-1710179222074711 : ℚ) / 576460752303423488⟩, ⟨(-3705216280058177 : ℚ) / 1152921504606846976, (-1620313179037301 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step152_accepted : step152.check = true := by
  apply step152.check_of_parts ABCFlow.Leg6Trace.Q0.step152_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
