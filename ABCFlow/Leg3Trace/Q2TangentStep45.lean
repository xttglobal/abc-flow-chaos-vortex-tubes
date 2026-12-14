/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState46
import ABCFlow.Leg3Data.Q2TangentState45
import ABCFlow.Leg3Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(71375130288133 : ℚ) / 1152921504606846976, (41811869752631 : ℚ) / 576460752303423488⟩, ⟨(-57197908065125 : ℚ) / 1152921504606846976, (-47505524160163 : ℚ) / 1152921504606846976⟩, ⟨(49608573678847 : ℚ) / 1152921504606846976, (58584153734395 : ℚ) / 1152921504606846976⟩], ![⟨(415300338795747 : ℚ) / 1152921504606846976, (123101541431961 : ℚ) / 288230376151711744⟩, ⟨(-115057348656449 : ℚ) / 144115188075855872, (-440503320504195 : ℚ) / 576460752303423488⟩, ⟨(-237445630525727 : ℚ) / 1152921504606846976, (-18719881865849 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg3Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
