/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState38
import ABCFlow.N0ReturnData.Q3TangentState37
import ABCFlow.N0ReturnTrace.Q3Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(6045047279871 : ℚ) / 288230376151711744, (1754046694937 : ℚ) / 72057594037927936⟩, ⟨(-14525944824645 : ℚ) / 1152921504606846976, (-11908010243399 : ℚ) / 1152921504606846976⟩, ⟨(8434613246785 : ℚ) / 576460752303423488, (9699781448453 : ℚ) / 576460752303423488⟩], ![⟨(52362567050027 : ℚ) / 576460752303423488, (126789351682079 : ℚ) / 1152921504606846976⟩, ⟨(-804411551084343 : ℚ) / 1152921504606846976, (-800870054728981 : ℚ) / 1152921504606846976⟩, ⟨(-634198436801597 : ℚ) / 1152921504606846976, (-75836669396615 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.N0ReturnTrace.Q3.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
