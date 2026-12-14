/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState87
import ABCFlow.N0ReturnData.Q2TangentState86
import ABCFlow.N0ReturnTrace.Q2Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(26109674899291 : ℚ) / 1152921504606846976, (12221142036913 : ℚ) / 288230376151711744⟩, ⟨(-488131587216301 : ℚ) / 1152921504606846976, (-214198678921079 : ℚ) / 576460752303423488⟩, ⟨(-539668655369333 : ℚ) / 1152921504606846976, (-240247384552889 : ℚ) / 576460752303423488⟩], ![⟨(1998247210137 : ℚ) / 144115188075855872, (98956106851609 : ℚ) / 1152921504606846976⟩, ⟨(-921651921522433 : ℚ) / 576460752303423488, (-407278005337785 : ℚ) / 288230376151711744⟩, ⟨(-899401299778909 : ℚ) / 576460752303423488, (-784869327317303 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.N0ReturnTrace.Q2.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
