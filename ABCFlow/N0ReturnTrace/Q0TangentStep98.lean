/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState99
import ABCFlow.N0ReturnData.Q0TangentState98
import ABCFlow.N0ReturnTrace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-251644291938939 : ℚ) / 1152921504606846976, (-120486664998363 : ℚ) / 576460752303423488⟩, ⟨(-296230154135493 : ℚ) / 288230376151711744, (-563071075487889 : ℚ) / 576460752303423488⟩, ⟨(-620221081926433 : ℚ) / 576460752303423488, (-296922049634213 : ℚ) / 288230376151711744⟩], ![⟨(-209960079179977 : ℚ) / 288230376151711744, (-781643175907459 : ℚ) / 1152921504606846976⟩, ⟨(-2126128364235019 : ℚ) / 576460752303423488, (-502548817761093 : ℚ) / 144115188075855872⟩, ⟨(-540477915650729 : ℚ) / 144115188075855872, (-2058840480383001 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.N0ReturnTrace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
