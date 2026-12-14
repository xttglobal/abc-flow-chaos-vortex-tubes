/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState47
import ABCFlow.Leg8Data.Q1TangentState46
import ABCFlow.Leg8Trace.Q1Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(50999329604679 : ℚ) / 576460752303423488, (119557486208661 : ℚ) / 1152921504606846976⟩, ⟨(-83751752261807 : ℚ) / 1152921504606846976, (-69617494664847 : ℚ) / 1152921504606846976⟩, ⟨(35662171015735 : ℚ) / 576460752303423488, (84337913355617 : ℚ) / 1152921504606846976⟩], ![⟨(496824460768589 : ℚ) / 1152921504606846976, (294314009467707 : ℚ) / 576460752303423488⟩, ⟨(-982627934986873 : ℚ) / 1152921504606846976, (-929913618760007 : ℚ) / 1152921504606846976⟩, ⟨(-153530627801505 : ℚ) / 1152921504606846976, (-13156661576791 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg8Trace.Q1.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
