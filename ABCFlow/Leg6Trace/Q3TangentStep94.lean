/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState95
import ABCFlow.Leg6Data.Q3TangentState94
import ABCFlow.Leg6Trace.Q3Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-6402096763901 : ℚ) / 288230376151711744, (-22709464256259 : ℚ) / 1152921504606846976⟩, ⟨(-57098294513941 : ℚ) / 1152921504606846976, (-54894187544265 : ℚ) / 1152921504606846976⟩, ⟨(-79785721507207 : ℚ) / 1152921504606846976, (-77515157243031 : ℚ) / 1152921504606846976⟩], ![⟨(15963559853827 : ℚ) / 288230376151711744, (39594300622607 : ℚ) / 576460752303423488⟩, ⟨(-133798572173329 : ℚ) / 144115188075855872, (-264354357237417 : ℚ) / 288230376151711744⟩, ⟨(-949482267392361 : ℚ) / 1152921504606846976, (-943513891237915 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg6Trace.Q3.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
