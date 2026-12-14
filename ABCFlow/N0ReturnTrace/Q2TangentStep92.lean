/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState93
import ABCFlow.N0ReturnData.Q2TangentState92
import ABCFlow.N0ReturnTrace.Q2Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-40536661888805 : ℚ) / 288230376151711744, (-31459721590997 : ℚ) / 288230376151711744⟩, ⟨(-500468722766059 : ℚ) / 576460752303423488, (-901808560949263 : ℚ) / 1152921504606846976⟩, ⟨(-516565943998319 : ℚ) / 576460752303423488, (-937140904201337 : ℚ) / 1152921504606846976⟩], ![⟨(-607590929553239 : ℚ) / 1152921504606846976, (-487136937723253 : ℚ) / 1152921504606846976⟩, ⟨(-455200550380049 : ℚ) / 144115188075855872, (-818350153443313 : ℚ) / 288230376151711744⟩, ⟨(-1798224971152617 : ℚ) / 576460752303423488, (-50460654335729 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.N0ReturnTrace.Q2.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
