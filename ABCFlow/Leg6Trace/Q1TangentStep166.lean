/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState167
import ABCFlow.Leg6Data.Q1TangentState166
import ABCFlow.Leg6Trace.Q1Step166

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step166 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step166
  inputBox := box166
  outputBox := box167
  tubeBox := ![![⟨(24501868259521 : ℚ) / 288230376151711744, (144967992344955 : ℚ) / 1152921504606846976⟩, ⟨(421323561842899 : ℚ) / 576460752303423488, (984580008854347 : ℚ) / 1152921504606846976⟩, ⟨(114989029740955 : ℚ) / 144115188075855872, (534894711732619 : ℚ) / 576460752303423488⟩], ![⟨(-69676136212949 : ℚ) / 576460752303423488, (-5513952042387 : ℚ) / 1152921504606846976⟩, ⟨(-1265559671345381 : ℚ) / 576460752303423488, (-2141952655818665 : ℚ) / 1152921504606846976⟩, ⟨(-2536179480659173 : ℚ) / 1152921504606846976, (-267290163001307 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step166_accepted : step166.check = true := by
  apply step166.check_of_parts ABCFlow.Leg6Trace.Q1.step166_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
