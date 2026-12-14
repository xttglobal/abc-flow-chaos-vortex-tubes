/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState130
import ABCFlow.Leg6Data.Q0TangentState129
import ABCFlow.Leg6Trace.Q0Step129

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step129 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step129
  inputBox := box129
  outputBox := box130
  tubeBox := ![![⟨(-679089237794447 : ℚ) / 1152921504606846976, (-37252066535261 : ℚ) / 72057594037927936⟩, ⟨(556101513897123 : ℚ) / 1152921504606846976, (632784118055235 : ℚ) / 1152921504606846976⟩, ⟨(-180403994878187 : ℚ) / 576460752303423488, (-33346135669997 : ℚ) / 144115188075855872⟩], ![⟨(2323555953215469 : ℚ) / 1152921504606846976, (2745563304388727 : ℚ) / 1152921504606846976⟩, ⟨(-1582232005523495 : ℚ) / 576460752303423488, (-2745563860991267 : ℚ) / 1152921504606846976⟩, ⟨(906396262442845 : ℚ) / 576460752303423488, (1103963499002781 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step129_accepted : step129.check = true := by
  apply step129.check_of_parts ABCFlow.Leg6Trace.Q0.step129_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
