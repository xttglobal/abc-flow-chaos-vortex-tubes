/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState103
import ABCFlow.Leg3Data.Q3TangentState102
import ABCFlow.Leg3Trace.Q3Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-160797296747721 : ℚ) / 1152921504606846976, (-67010861738867 : ℚ) / 576460752303423488⟩, ⟨(-796370343293235 : ℚ) / 1152921504606846976, (-176753152132713 : ℚ) / 288230376151711744⟩, ⟨(-53452344541879 : ℚ) / 72057594037927936, (-190975338463487 : ℚ) / 288230376151711744⟩], ![⟨(-556452812604373 : ℚ) / 1152921504606846976, (-436767914071991 : ℚ) / 1152921504606846976⟩, ⟨(-3272417287921431 : ℚ) / 1152921504606846976, (-2892146038678991 : ℚ) / 1152921504606846976⟩, ⟨(-1704043633920691 : ℚ) / 576460752303423488, (-1512795230511683 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg3Trace.Q3.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
