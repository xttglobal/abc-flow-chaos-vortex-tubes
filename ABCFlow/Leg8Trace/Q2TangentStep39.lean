/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState40
import ABCFlow.Leg8Data.Q2TangentState39
import ABCFlow.Leg8Trace.Q2Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(17248065736811 : ℚ) / 576460752303423488, (40152521653721 : ℚ) / 1152921504606846976⟩, ⟨(-22597838391415 : ℚ) / 1152921504606846976, (-18621071068377 : ℚ) / 1152921504606846976⟩, ⟨(5919755060679 : ℚ) / 288230376151711744, (27458892110165 : ℚ) / 1152921504606846976⟩], ![⟨(18775972705613 : ℚ) / 144115188075855872, (179942403500997 : ℚ) / 1152921504606846976⟩, ⟨(-816361734897727 : ℚ) / 1152921504606846976, (-811775125139147 : ℚ) / 1152921504606846976⟩, ⟨(-582572165183471 : ℚ) / 1152921504606846976, (-271767757456509 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg8Trace.Q2.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
