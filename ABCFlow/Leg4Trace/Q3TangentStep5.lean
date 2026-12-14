/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState6
import ABCFlow.Leg4Data.Q3TangentState5
import ABCFlow.Leg4Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-252340895985 : ℚ) / 576460752303423488, (-103662973293 : ℚ) / 288230376151711744⟩, ⟨(-51074082651 : ℚ) / 36028797018963968, (-795373734305 : ℚ) / 576460752303423488⟩, ⟨(801770527233 : ℚ) / 1152921504606846976, (115835164369 : ℚ) / 144115188075855872⟩], ![⟨(-91158110547031 : ℚ) / 288230376151711744, (-351107424820305 : ℚ) / 1152921504606846976⟩, ⟨(-100153213416523 : ℚ) / 1152921504606846976, (-53573684501545 : ℚ) / 1152921504606846976⟩, ⟨(-96373991551441 : ℚ) / 1152921504606846976, (-37299650885917 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg4Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
