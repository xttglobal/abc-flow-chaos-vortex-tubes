/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState47
import ABCFlow.Leg4Data.Q0TangentState46
import ABCFlow.Leg4Trace.Q0Step46

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step46 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step46
  inputBox := box46
  outputBox := box47
  tubeBox := ![![⟨(2466024186687 : ℚ) / 36028797018963968, (46275460527049 : ℚ) / 576460752303423488⟩, ⟨(-64767643449601 : ℚ) / 1152921504606846976, (-1682201424363 : ℚ) / 36028797018963968⟩, ⟨(55537907657085 : ℚ) / 1152921504606846976, (16436294408499 : ℚ) / 288230376151711744⟩], ![⟨(199725347169911 : ℚ) / 576460752303423488, (474232990814547 : ℚ) / 1152921504606846976⟩, ⟨(-885203419103753 : ℚ) / 1152921504606846976, (-847189278233647 : ℚ) / 1152921504606846976⟩, ⟨(-217100668914975 : ℚ) / 1152921504606846976, (-129879884472015 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step46_accepted : step46.check = true := by
  apply step46.check_of_parts ABCFlow.Leg4Trace.Q0.step46_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
