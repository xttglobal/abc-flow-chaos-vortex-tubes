/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState60
import ABCFlow.Leg4Data.Q3TangentState59
import ABCFlow.Leg4Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(271671728725309 : ℚ) / 576460752303423488, (301674623125653 : ℚ) / 576460752303423488⟩, ⟨(-541824353317177 : ℚ) / 1152921504606846976, (-481793335822175 : ℚ) / 1152921504606846976⟩, ⟨(106838784395949 : ℚ) / 288230376151711744, (119100548651005 : ℚ) / 288230376151711744⟩], ![⟨(2956627798588367 : ℚ) / 1152921504606846976, (1648692623445575 : ℚ) / 576460752303423488⟩, ⟨(-3363370047543587 : ℚ) / 1152921504606846976, (-3027197374048433 : ℚ) / 1152921504606846976⟩, ⟨(2329567787884389 : ℚ) / 1152921504606846976, (2654145635773343 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg4Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
