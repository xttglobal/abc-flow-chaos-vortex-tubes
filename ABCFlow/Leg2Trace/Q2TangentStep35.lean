/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState36
import ABCFlow.Leg2Data.Q2TangentState35
import ABCFlow.Leg2Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(16808507891867 : ℚ) / 1152921504606846976, (19444412384803 : ℚ) / 1152921504606846976⟩, ⟨(-4538422860273 : ℚ) / 576460752303423488, (-1846886692201 : ℚ) / 288230376151711744⟩, ⟨(3012109296833 : ℚ) / 288230376151711744, (13731361212997 : ℚ) / 1152921504606846976⟩], ![⟨(69452521391195 : ℚ) / 1152921504606846976, (21477346448443 : ℚ) / 288230376151711744⟩, ⟨(-798742978628675 : ℚ) / 1152921504606846976, (-792791589350639 : ℚ) / 1152921504606846976⟩, ⟨(-671282029728521 : ℚ) / 1152921504606846976, (-327272710262459 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg2Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
