/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState62
import ABCFlow.Leg8Data.Q1TangentState61
import ABCFlow.Leg8Trace.Q1Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(90061924298793 : ℚ) / 144115188075855872, (755204642309765 : ℚ) / 1152921504606846976⟩, ⟨(-701847504775859 : ℚ) / 1152921504606846976, (-660958211765919 : ℚ) / 1152921504606846976⟩, ⟨(553225024005617 : ℚ) / 1152921504606846976, (144685725450341 : ℚ) / 288230376151711744⟩], ![⟨(3707818033129607 : ℚ) / 1152921504606846976, (486457700705393 : ℚ) / 144115188075855872⟩, ⟨(-4041383687818665 : ℚ) / 1152921504606846976, (-3829694487455197 : ℚ) / 1152921504606846976⟩, ⟨(1503051468745911 : ℚ) / 576460752303423488, (199682507634031 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg8Trace.Q1.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
