/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState55
import ABCFlow.N0ReturnData.Q3TangentState54
import ABCFlow.N0ReturnTrace.Q3Step54

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step54 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step54
  inputBox := box54
  outputBox := box55
  tubeBox := ![![⟨(335569146756781 : ℚ) / 1152921504606846976, (193805738280741 : ℚ) / 576460752303423488⟩, ⟨(-323107322698089 : ℚ) / 1152921504606846976, (-274507200797415 : ℚ) / 1152921504606846976⟩, ⟨(252748137043697 : ℚ) / 1152921504606846976, (147085742440959 : ℚ) / 576460752303423488⟩], ![⟨(1831308840578251 : ℚ) / 1152921504606846976, (2126679569089143 : ℚ) / 1152921504606846976⟩, ⟨(-2223112226284481 : ℚ) / 1152921504606846976, (-977943057776215 : ℚ) / 576460752303423488⟩, ⟨(1191030216540707 : ℚ) / 1152921504606846976, (1470018207746199 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step54_accepted : step54.check = true := by
  apply step54.check_of_parts ABCFlow.N0ReturnTrace.Q3.step54_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
