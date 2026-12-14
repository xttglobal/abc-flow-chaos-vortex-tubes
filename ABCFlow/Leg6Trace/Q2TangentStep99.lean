/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState100
import ABCFlow.Leg6Data.Q2TangentState99
import ABCFlow.Leg6Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-12554899980311 : ℚ) / 288230376151711744, (-43388172608547 : ℚ) / 1152921504606846976⟩, ⟨(-39747286908183 : ℚ) / 1152921504606846976, (-33549753428253 : ℚ) / 1152921504606846976⟩, ⟨(-91935905421141 : ℚ) / 1152921504606846976, (-11104604560203 : ℚ) / 144115188075855872⟩], ![⟨(79846922082351 : ℚ) / 576460752303423488, (11894610851411 : ℚ) / 72057594037927936⟩, ⟨(-541576902991731 : ℚ) / 576460752303423488, (-134859474836301 : ℚ) / 144115188075855872⟩, ⟨(-428781892347155 : ℚ) / 576460752303423488, (-12737003140039 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg6Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
