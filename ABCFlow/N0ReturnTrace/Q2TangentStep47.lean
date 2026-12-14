/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState48
import ABCFlow.N0ReturnData.Q2TangentState47
import ABCFlow.N0ReturnTrace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(112970652944981 : ℚ) / 1152921504606846976, (132463034664287 : ℚ) / 1152921504606846976⟩, ⟨(-95297285953801 : ℚ) / 1152921504606846976, (-39644522145249 : ℚ) / 576460752303423488⟩, ⟨(39886029484661 : ℚ) / 576460752303423488, (94418890917923 : ℚ) / 1152921504606846976⟩], ![⟨(592239118042079 : ℚ) / 1152921504606846976, (701100076220737 : ℚ) / 1152921504606846976⟩, ⟨(-1048505787916385 : ℚ) / 1152921504606846976, (-979255959619789 : ℚ) / 1152921504606846976⟩, ⟨(-42024019547883 : ℚ) / 1152921504606846976, (18452622833851 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.N0ReturnTrace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
