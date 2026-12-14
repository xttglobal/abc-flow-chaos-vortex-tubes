/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState63
import ABCFlow.Leg4Data.Q3TangentState62
import ABCFlow.Leg4Trace.Q3Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(666047628891775 : ℚ) / 1152921504606846976, (699626416553535 : ℚ) / 1152921504606846976⟩, ⟨(-163532905588195 : ℚ) / 288230376151711744, (-153788612831391 : ℚ) / 288230376151711744⟩, ⟨(130923262882419 : ℚ) / 288230376151711744, (549452031841631 : ℚ) / 1152921504606846976⟩], ![⟨(3622821930120519 : ℚ) / 1152921504606846976, (953418089964973 : ℚ) / 288230376151711744⟩, ⟨(-3955380616338007 : ℚ) / 1152921504606846976, (-3739441564886293 : ℚ) / 1152921504606846976⟩, ⟨(2998015436189883 : ℚ) / 1152921504606846976, (1596735936155189 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg4Trace.Q3.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
