/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState15
import ABCFlow.Leg4Data.Q3TangentState14
import ABCFlow.Leg4Trace.Q3Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(816895707639 : ℚ) / 1152921504606846976, (991470670009 : ℚ) / 1152921504606846976⟩, ⟨(-636565914641 : ℚ) / 1152921504606846976, (-522305945479 : ℚ) / 1152921504606846976⟩, ⟨(331491889007 : ℚ) / 288230376151711744, (1418549620425 : ℚ) / 1152921504606846976⟩], ![⟨(-83369351588471 : ℚ) / 576460752303423488, (-36319333995955 : ℚ) / 288230376151711744⟩, ⟨(-188590530042993 : ℚ) / 576460752303423488, (-175229601559661 : ℚ) / 576460752303423488⟩, ⟨(-86226576470039 : ℚ) / 288230376151711744, (-316920491271125 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg4Trace.Q3.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
