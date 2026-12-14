/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState40
import ABCFlow.N0ReturnData.Q0TangentState39
import ABCFlow.N0ReturnTrace.Q0Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(31868920907 : ℚ) / 1125899906842624, (37990859534605 : ℚ) / 1152921504606846976⟩, ⟨(-10727362160125 : ℚ) / 576460752303423488, (-17679095726553 : ℚ) / 1152921504606846976⟩, ⟨(11207571842051 : ℚ) / 576460752303423488, (26001618623751 : ℚ) / 1152921504606846976⟩], ![⟨(37614652241899 : ℚ) / 288230376151711744, (45066768839977 : ℚ) / 288230376151711744⟩, ⟨(-404046547188797 : ℚ) / 576460752303423488, (-200880862825611 : ℚ) / 288230376151711744⟩, ⟨(-573229454595475 : ℚ) / 1152921504606846976, (-266985058998157 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.N0ReturnTrace.Q0.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
