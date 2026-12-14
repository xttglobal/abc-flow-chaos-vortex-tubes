/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState108
import ABCFlow.Leg8Data.Q2TangentState107
import ABCFlow.Leg8Trace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-49871912631989 : ℚ) / 1152921504606846976, (-11250539946087 : ℚ) / 576460752303423488⟩, ⟨(-130533496565635 : ℚ) / 288230376151711744, (-446354548470887 : ℚ) / 1152921504606846976⟩, ⟨(-145350474912863 : ℚ) / 288230376151711744, (-125984585892669 : ℚ) / 288230376151711744⟩], ![⟨(-13575958032291 : ℚ) / 288230376151711744, (41600810555231 : ℚ) / 1152921504606846976⟩, ⟨(-448462934864063 : ℚ) / 288230376151711744, (-1523674998835865 : ℚ) / 1152921504606846976⟩, ⟨(-483678527732229 : ℚ) / 288230376151711744, (-1670031098229829 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.Leg8Trace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
