/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState51
import ABCFlow.N0ReturnData.Q0TangentState50
import ABCFlow.N0ReturnTrace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(90942532493349 : ℚ) / 576460752303423488, (212973435869175 : ℚ) / 1152921504606846976⟩, ⟨(-164019290770181 : ℚ) / 1152921504606846976, (-137049783465367 : ℚ) / 1152921504606846976⟩, ⟨(132187430641133 : ℚ) / 1152921504606846976, (39075329652463 : ℚ) / 288230376151711744⟩], ![⟨(30239623131089 : ℚ) / 36028797018963968, (142683798983857 : ℚ) / 144115188075855872⟩, ⟨(-1370723937294131 : ℚ) / 1152921504606846976, (-1235902800109493 : ℚ) / 1152921504606846976⟩, ⟨(352872405884201 : ℚ) / 1152921504606846976, (525370012008589 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.N0ReturnTrace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
