/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState104
import ABCFlow.Leg4Data.Q0TangentState103
import ABCFlow.Leg4Trace.Q0Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-194493988369709 : ℚ) / 1152921504606846976, (-165751263353453 : ℚ) / 1152921504606846976⟩, ⟨(-30814172721309 : ℚ) / 36028797018963968, (-882033236884391 : ℚ) / 1152921504606846976⟩, ⟨(-525513490997479 : ℚ) / 576460752303423488, (-946451522955847 : ℚ) / 1152921504606846976⟩], ![⟨(-584581973403081 : ℚ) / 1152921504606846976, (-236876236691535 : ℚ) / 576460752303423488⟩, ⟨(-3399123071898471 : ℚ) / 1152921504606846976, (-3021110954515177 : ℚ) / 1152921504606846976⟩, ⟨(-881954355626423 : ℚ) / 288230376151711744, (-788069665969861 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg4Trace.Q0.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
