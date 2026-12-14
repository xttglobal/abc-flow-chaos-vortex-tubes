/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState46
import ABCFlow.Leg2Data.Q0TangentState45
import ABCFlow.Leg2Trace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(76725637758705 : ℚ) / 1152921504606846976, (89889865372611 : ℚ) / 1152921504606846976⟩, ⟨(-61526937756671 : ℚ) / 1152921504606846976, (-3193845322393 : ℚ) / 72057594037927936⟩, ⟨(26657227310657 : ℚ) / 576460752303423488, (62956338861293 : ℚ) / 1152921504606846976⟩], ![⟨(105364667834019 : ℚ) / 288230376151711744, (499666206136863 : ℚ) / 1152921504606846976⟩, ⟨(-231318558664727 : ℚ) / 288230376151711744, (-221195290738563 : ℚ) / 288230376151711744⟩, ⟨(-231475451449683 : ℚ) / 1152921504606846976, (-71454460182639 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg2Trace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
