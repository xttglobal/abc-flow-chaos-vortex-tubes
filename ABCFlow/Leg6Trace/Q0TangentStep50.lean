/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState51
import ABCFlow.Leg6Data.Q0TangentState50
import ABCFlow.Leg6Trace.Q0Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(-4197976268341 : ℚ) / 1152921504606846976, (-592956403447 : ℚ) / 1152921504606846976⟩, ⟨(-16888410153797 : ℚ) / 576460752303423488, (-7648254341791 : ℚ) / 288230376151711744⟩, ⟨(23032958959977 : ℚ) / 1152921504606846976, (13061268413173 : ℚ) / 576460752303423488⟩], ![⟨(64376070043539 : ℚ) / 1152921504606846976, (12069540724239 : ℚ) / 144115188075855872⟩, ⟨(-204997870050445 : ℚ) / 1152921504606846976, (-76221763194231 : ℚ) / 576460752303423488⟩, ⟨(491068261242857 : ℚ) / 1152921504606846976, (500590654502551 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg6Trace.Q0.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
