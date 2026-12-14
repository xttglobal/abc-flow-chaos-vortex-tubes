/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState75
import ABCFlow.N0ReturnData.Q2TangentState74
import ABCFlow.N0ReturnTrace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(12780069663383 : ℚ) / 72057594037927936, (230360465850839 : ℚ) / 1152921504606846976⟩, ⟨(-238293064493799 : ℚ) / 1152921504606846976, (-218460653542255 : ℚ) / 1152921504606846976⟩, ⟨(-66184528820835 : ℚ) / 1152921504606846976, (-25781696538813 : ℚ) / 1152921504606846976⟩], ![⟨(431037450329781 : ℚ) / 576460752303423488, (3988109930651 : ℚ) / 4503599627370496⟩, ⟨(-1305170954170653 : ℚ) / 1152921504606846976, (-579042684504895 : ℚ) / 576460752303423488⟩, ⟨(29287478820859 : ℚ) / 288230376151711744, (317285795090137 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.N0ReturnTrace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
