/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState174
import ABCFlow.Leg6Data.Q3TangentState173
import ABCFlow.Leg6Trace.Q3Step173

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step173 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step173
  inputBox := box173
  outputBox := box174
  tubeBox := ![![⟨(-48623817330301 : ℚ) / 576460752303423488, (-68464926397991 : ℚ) / 1152921504606846976⟩, ⟨(319545493661891 : ℚ) / 1152921504606846976, (389161120806641 : ℚ) / 1152921504606846976⟩, ⟨(110942127809391 : ℚ) / 288230376151711744, (498468639240845 : ℚ) / 1152921504606846976⟩], ![⟨(5944859693057 : ℚ) / 18014398509481984, (29025996597687 : ℚ) / 72057594037927936⟩, ⟨(-1016170113864767 : ℚ) / 1152921504606846976, (-100617091046459 : ℚ) / 144115188075855872⟩, ⟨(-1233309425642233 : ℚ) / 1152921504606846976, (-271312085949017 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step173_accepted : step173.check = true := by
  apply step173.check_of_parts ABCFlow.Leg6Trace.Q3.step173_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
