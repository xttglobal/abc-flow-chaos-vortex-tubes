/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState21
import ABCFlow.Leg7Data.Q3TangentState20
import ABCFlow.Leg7Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2498970555651 : ℚ) / 1152921504606846976, (2830472239861 : ℚ) / 1152921504606846976⟩, ⟨(-95002237657 : ℚ) / 288230376151711744, (-178550450325 : ℚ) / 576460752303423488⟩, ⟨(2628030860723 : ℚ) / 1152921504606846976, (721217570979 : ℚ) / 288230376151711744⟩], ![⟨(-72795542985805 : ℚ) / 1152921504606846976, (-7650280816915 : ℚ) / 144115188075855872⟩, ⟨(-278118249509633 : ℚ) / 576460752303423488, (-525765550045443 : ℚ) / 1152921504606846976⟩, ⟨(-131597209117849 : ℚ) / 288230376151711744, (-497345468385039 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg7Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
