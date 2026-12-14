/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState46
import ABCFlow.N0ReturnData.Q0TangentState45
import ABCFlow.N0ReturnTrace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(82440882899663 : ℚ) / 1152921504606846976, (96585077990293 : ℚ) / 1152921504606846976⟩, ⟨(-66103357808093 : ℚ) / 1152921504606846976, (-54902469363445 : ℚ) / 1152921504606846976⟩, ⟨(57279046976387 : ℚ) / 1152921504606846976, (67637116518263 : ℚ) / 1152921504606846976⟩], ![⟨(211119375816011 : ℚ) / 576460752303423488, (62574512352111 : ℚ) / 144115188075855872⟩, ⟨(-463178071689777 : ℚ) / 576460752303423488, (-885746142016247 : ℚ) / 1152921504606846976⟩, ⟨(-231347188219843 : ℚ) / 1152921504606846976, (-71329486223279 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.N0ReturnTrace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
