/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState132
import ABCFlow.Leg6Data.Q3TangentState131
import ABCFlow.Leg6Trace.Q3Step131

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step131 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step131
  inputBox := box131
  outputBox := box132
  tubeBox := ![![⟨(-544642072055307 : ℚ) / 1152921504606846976, (-927571860263 : ℚ) / 2251799813685248⟩, ⟨(446656341480669 : ℚ) / 1152921504606846976, (255254417751993 : ℚ) / 576460752303423488⟩, ⟨(-98013623896425 : ℚ) / 576460752303423488, (-55358443635517 : ℚ) / 576460752303423488⟩], ![⟨(432899922429111 : ℚ) / 288230376151711744, (1044457682242429 : ℚ) / 576460752303423488⟩, ⟨(-1254835855501465 : ℚ) / 576460752303423488, (-2151092249949281 : ℚ) / 1152921504606846976⟩, ⟨(1184437522534233 : ℚ) / 1152921504606846976, (12037577233745 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step131_accepted : step131.check = true := by
  apply step131.check_of_parts ABCFlow.Leg6Trace.Q3.step131_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
