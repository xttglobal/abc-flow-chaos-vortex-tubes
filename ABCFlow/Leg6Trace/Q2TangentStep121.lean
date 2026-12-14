/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState122
import ABCFlow.Leg6Data.Q2TangentState121
import ABCFlow.Leg6Trace.Q2Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(-127439912023019 : ℚ) / 144115188075855872, (-949959647504507 : ℚ) / 1152921504606846976⟩, ⟨(413716694401803 : ℚ) / 576460752303423488, (903702332488447 : ℚ) / 1152921504606846976⟩, ⟨(-96266809269715 : ℚ) / 144115188075855872, (-90056760866643 : ℚ) / 144115188075855872⟩], ![⟨(4190248554445817 : ℚ) / 1152921504606846976, (2257469811991863 : ℚ) / 576460752303423488⟩, ⟨(-4752600056131279 : ℚ) / 1152921504606846976, (-1101011678739179 : ℚ) / 288230376151711744⟩, ⟨(52557093369487 : ℚ) / 18014398509481984, (1844802290754647 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg6Trace.Q2.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
