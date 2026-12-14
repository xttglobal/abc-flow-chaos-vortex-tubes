/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState98
import ABCFlow.Leg3Data.Q3TangentState97
import ABCFlow.Leg3Trace.Q3Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-226783027184651 : ℚ) / 1152921504606846976, (-53690902665411 : ℚ) / 288230376151711744⟩, ⟨(-1070797434543765 : ℚ) / 1152921504606846976, (-525369975669153 : ℚ) / 576460752303423488⟩, ⟨(-1118662026870659 : ℚ) / 1152921504606846976, (-273136464186089 : ℚ) / 288230376151711744⟩], ![⟨(-108582150701477 : ℚ) / 144115188075855872, (-830644709472127 : ℚ) / 1152921504606846976⟩, ⟨(-2192549323214059 : ℚ) / 576460752303423488, (-4282161543401199 : ℚ) / 1152921504606846976⟩, ⟨(-1113541426334209 : ℚ) / 288230376151711744, (-2159821957735215 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg3Trace.Q3.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
