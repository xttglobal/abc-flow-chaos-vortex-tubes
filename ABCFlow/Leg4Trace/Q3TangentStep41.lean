/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState42
import ABCFlow.Leg4Data.Q3TangentState41
import ABCFlow.Leg4Trace.Q3Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(9018212917575 : ℚ) / 288230376151711744, (21054098988981 : ℚ) / 576460752303423488⟩, ⟨(-6380485676153 : ℚ) / 288230376151711744, (-21109570393361 : ℚ) / 1152921504606846976⟩, ⟨(24725957870253 : ℚ) / 1152921504606846976, (1807041145683 : ℚ) / 72057594037927936⟩], ![⟨(171080707214825 : ℚ) / 1152921504606846976, (102257090975431 : ℚ) / 576460752303423488⟩, ⟨(-197266524852301 : ℚ) / 288230376151711744, (-98100340222969 : ℚ) / 144115188075855872⟩, ⟨(-260621791498121 : ℚ) / 576460752303423488, (-474340815236821 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg4Trace.Q3.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
