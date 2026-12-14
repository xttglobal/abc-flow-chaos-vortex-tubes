/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState66
import ABCFlow.Leg4Data.Q0TangentState65
import ABCFlow.Leg4Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(611438629335963 : ℚ) / 1152921504606846976, (655813295740553 : ℚ) / 1152921504606846976⟩, ⟨(-78120424204437 : ℚ) / 144115188075855872, (-293408368810525 : ℚ) / 576460752303423488⟩, ⟨(453354094809327 : ℚ) / 1152921504606846976, (249909425960765 : ℚ) / 576460752303423488⟩], ![⟨(3238177005023885 : ℚ) / 1152921504606846976, (1754500679714263 : ℚ) / 576460752303423488⟩, ⟨(-928535218003049 : ℚ) / 288230376151711744, (-3465999849704793 : ℚ) / 1152921504606846976⟩, ⟨(2725617140773715 : ℚ) / 1152921504606846976, (740191533945979 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg4Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
