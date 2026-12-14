/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState21
import ABCFlow.Leg6Data.Q2TangentState20
import ABCFlow.Leg6Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(-17297032448017 : ℚ) / 1152921504606846976, (-2069353021325 : ℚ) / 144115188075855872⟩, ⟨(-419008233637 : ℚ) / 18014398509481984, (-12558179288151 : ℚ) / 576460752303423488⟩, ⟨(-5179285118241 : ℚ) / 1152921504606846976, (-3783276633525 : ℚ) / 1152921504606846976⟩], ![⟨(-207494322548411 : ℚ) / 1152921504606846976, (-93290117751067 : ℚ) / 576460752303423488⟩, ⟨(414773263765175 : ℚ) / 1152921504606846976, (475128494487287 : ℚ) / 1152921504606846976⟩, ⟨(556644421475183 : ℚ) / 1152921504606846976, (315876217709663 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg6Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
