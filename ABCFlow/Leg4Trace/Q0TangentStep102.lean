/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState103
import ABCFlow.Leg4Data.Q0TangentState102
import ABCFlow.Leg4Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-54329669231741 : ℚ) / 288230376151711744, (-192082386103849 : ℚ) / 1152921504606846976⟩, ⟨(-538304875203227 : ℚ) / 576460752303423488, (-488742406328311 : ℚ) / 576460752303423488⟩, ⟨(-1139755865687915 : ℚ) / 1152921504606846976, (-521118416299091 : ℚ) / 576460752303423488⟩], ![⟨(-83853215967979 : ℚ) / 144115188075855872, (-284822996485133 : ℚ) / 576460752303423488⟩, ⟨(-3707850830805547 : ℚ) / 1152921504606846976, (-836177908041025 : ℚ) / 288230376151711744⟩, ⟨(-1912624055557189 : ℚ) / 576460752303423488, (-3471384990170703 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg4Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
