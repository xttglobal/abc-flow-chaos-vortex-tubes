/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState46
import ABCFlow.N0ReturnData.Q2TangentState45
import ABCFlow.N0ReturnTrace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(82360299003439 : ℚ) / 1152921504606846976, (96489719334617 : ℚ) / 1152921504606846976⟩, ⟨(-66011816521325 : ℚ) / 1152921504606846976, (-27413104831487 : ℚ) / 576460752303423488⟩, ⟨(57212266184415 : ℚ) / 1152921504606846976, (67557094791163 : ℚ) / 1152921504606846976⟩], ![⟨(212030184686007 : ℚ) / 576460752303423488, (125680204624643 : ℚ) / 288230376151711744⟩, ⟨(-464414222777339 : ℚ) / 576460752303423488, (-444015739537909 : ℚ) / 576460752303423488⟩, ⟨(-231443557931013 : ℚ) / 1152921504606846976, (-142529128341289 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.N0ReturnTrace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
