/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState16
import ABCFlow.N0ReturnData.Q3TangentState15
import ABCFlow.N0ReturnTrace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(76139165989 : ℚ) / 72057594037927936, (1440667517161 : ℚ) / 1152921504606846976⟩, ⟨(-654289906069 : ℚ) / 1152921504606846976, (-530384397171 : ℚ) / 1152921504606846976⟩, ⟨(1746510859555 : ℚ) / 1152921504606846976, (470593393561 : ℚ) / 288230376151711744⟩], ![⟨(-73156992300103 : ℚ) / 576460752303423488, (-31656021814489 : ℚ) / 288230376151711744⟩, ⟨(-404343753700203 : ℚ) / 1152921504606846976, (-377503179176451 : ℚ) / 1152921504606846976⟩, ⟨(-371007775176003 : ℚ) / 1152921504606846976, (-171670537093893 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.N0ReturnTrace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
