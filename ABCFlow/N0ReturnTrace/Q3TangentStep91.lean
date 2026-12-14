/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState92
import ABCFlow.N0ReturnData.Q3TangentState91
import ABCFlow.N0ReturnTrace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-31801915534191 : ℚ) / 288230376151711744, (-90988938672621 : ℚ) / 1152921504606846976⟩, ⟨(-906034580888527 : ℚ) / 1152921504606846976, (-807633520863669 : ℚ) / 1152921504606846976⟩, ⟨(-459200931473 : ℚ) / 562949953421312, (-845480475135503 : ℚ) / 1152921504606846976⟩], ![⟨(-7768976419623 : ℚ) / 18014398509481984, (-377396141621935 : ℚ) / 1152921504606846976⟩, ⟨(-3320208901777287 : ℚ) / 1152921504606846976, (-2954941870938437 : ℚ) / 1152921504606846976⟩, ⟨(-3273861533659493 : ℚ) / 1152921504606846976, (-181913462927479 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.N0ReturnTrace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
