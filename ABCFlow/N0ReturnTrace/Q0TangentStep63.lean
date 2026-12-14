/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState64
import ABCFlow.N0ReturnData.Q0TangentState63
import ABCFlow.N0ReturnTrace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(650793630898709 : ℚ) / 1152921504606846976, (682666984783101 : ℚ) / 1152921504606846976⟩, ⟨(-320849677719719 : ℚ) / 576460752303423488, (-308613735732913 : ℚ) / 576460752303423488⟩, ⟨(7503257309463 : ℚ) / 18014398509481984, (128669168241801 : ℚ) / 288230376151711744⟩], ![⟨(1755773445180557 : ℚ) / 576460752303423488, (1857145421185903 : ℚ) / 576460752303423488⟩, ⟨(-1951237314025755 : ℚ) / 576460752303423488, (-3731283998209745 : ℚ) / 1152921504606846976⟩, ⟨(2901831648614575 : ℚ) / 1152921504606846976, (1532533197419557 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.N0ReturnTrace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
