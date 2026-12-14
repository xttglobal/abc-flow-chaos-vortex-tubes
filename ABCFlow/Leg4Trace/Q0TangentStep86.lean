/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState87
import ABCFlow.Leg4Data.Q0TangentState86
import ABCFlow.Leg4Trace.Q0Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(15115333946125 : ℚ) / 288230376151711744, (77031653321807 : ℚ) / 1152921504606846976⟩, ⟨(-194636976543183 : ℚ) / 576460752303423488, (-21497961170491 : ℚ) / 72057594037927936⟩, ⟨(-109975965185333 : ℚ) / 288230376151711744, (-391551945697039 : ℚ) / 1152921504606846976⟩], ![⟨(141236854502321 : ℚ) / 1152921504606846976, (204549431153989 : ℚ) / 1152921504606846976⟩, ⟨(-1426972266175199 : ℚ) / 1152921504606846976, (-1273658496551051 : ℚ) / 1152921504606846976⟩, ⟨(-1371479192305309 : ℚ) / 1152921504606846976, (-1188512734531353 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg4Trace.Q0.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
