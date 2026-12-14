/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState153
import ABCFlow.Leg6Data.Q3TangentState152
import ABCFlow.Leg6Trace.Q3Step152

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step152 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step152
  inputBox := box152
  outputBox := box153
  tubeBox := ![![⟨(19389206487005 : ℚ) / 144115188075855872, (107293018773505 : ℚ) / 576460752303423488⟩, ⟨(679126966698961 : ℚ) / 576460752303423488, (1526809185496333 : ℚ) / 1152921504606846976⟩, ⟨(713328541203583 : ℚ) / 576460752303423488, (198749552609385 : ℚ) / 144115188075855872⟩], ![⟨(-157288626342375 : ℚ) / 288230376151711744, (-497021575779395 : ℚ) / 1152921504606846976⟩, ⟨(-3904578315524101 : ℚ) / 1152921504606846976, (-3439691662168487 : ℚ) / 1152921504606846976⟩, ⟨(-3728604952930823 : ℚ) / 1152921504606846976, (-3260153818116533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step152_accepted : step152.check = true := by
  apply step152.check_of_parts ABCFlow.Leg6Trace.Q3.step152_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
