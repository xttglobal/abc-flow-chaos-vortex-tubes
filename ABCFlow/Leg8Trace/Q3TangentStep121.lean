/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState122
import ABCFlow.Leg8Data.Q3TangentState121
import ABCFlow.Leg8Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(276463231860437 : ℚ) / 1152921504606846976, (82444954223707 : ℚ) / 288230376151711744⟩, ⟨(110839665028139 : ℚ) / 1152921504606846976, (172128281887925 : ℚ) / 1152921504606846976⟩, ⟨(-426257504947659 : ℚ) / 1152921504606846976, (-188333469449223 : ℚ) / 576460752303423488⟩], ![⟨(1148643579475219 : ℚ) / 1152921504606846976, (345789124958367 : ℚ) / 288230376151711744⟩, ⟨(281572530152603 : ℚ) / 576460752303423488, (206154575065761 : ℚ) / 288230376151711744⟩, ⟨(-1735709295647687 : ℚ) / 1152921504606846976, (-1496041354559547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg8Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
