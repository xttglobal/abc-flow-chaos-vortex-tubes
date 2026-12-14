/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState45
import ABCFlow.Leg7Data.Q2TangentState44
import ABCFlow.Leg7Trace.Q2Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(33605663829345 : ℚ) / 576460752303423488, (39305453217213 : ℚ) / 576460752303423488⟩, ⟨(-6369569021409 : ℚ) / 144115188075855872, (-42285246992873 : ℚ) / 1152921504606846976⟩, ⟨(45829314093953 : ℚ) / 1152921504606846976, (53921668860875 : ℚ) / 1152921504606846976⟩], ![⟨(82772836083393 : ℚ) / 288230376151711744, (196444184719237 : ℚ) / 576460752303423488⟩, ⟨(-944432528675101 : ℚ) / 1152921504606846976, (-920488043661337 : ℚ) / 1152921504606846976⟩, ⟨(-105561659236711 : ℚ) / 288230376151711744, (-173766849790401 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg7Trace.Q2.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
