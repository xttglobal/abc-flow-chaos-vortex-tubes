/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState83
import ABCFlow.Leg7Data.Q1TangentState82
import ABCFlow.Leg7Trace.Q1Step82

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step82 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step82
  inputBox := box82
  outputBox := box83
  tubeBox := ![![⟨(63915483222979 : ℚ) / 576460752303423488, (71240810804345 : ℚ) / 576460752303423488⟩, ⟨(-153640020937305 : ℚ) / 576460752303423488, (-281261927706795 : ℚ) / 1152921504606846976⟩, ⟨(-338269100303243 : ℚ) / 1152921504606846976, (-296703446412409 : ℚ) / 1152921504606846976⟩], ![⟨(192907765854113 : ℚ) / 576460752303423488, (459054238415285 : ℚ) / 1152921504606846976⟩, ⟨(-313275850342161 : ℚ) / 288230376151711744, (-1175379243627893 : ℚ) / 1152921504606846976⟩, ⟨(-492664993008575 : ℚ) / 576460752303423488, (-204159852859895 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step82_accepted : step82.check = true := by
  apply step82.check_of_parts ABCFlow.Leg7Trace.Q1.step82_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
