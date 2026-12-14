/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState88
import ABCFlow.Leg4Data.Q2TangentState87
import ABCFlow.Leg4Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(42494512132783 : ℚ) / 1152921504606846976, (30782053389537 : ℚ) / 576460752303423488⟩, ⟨(-220850142277397 : ℚ) / 576460752303423488, (-24273954585591 : ℚ) / 72057594037927936⟩, ⟨(-246584207847209 : ℚ) / 576460752303423488, (-439080900221357 : ℚ) / 1152921504606846976⟩], ![⟨(4978304787521 : ℚ) / 72057594037927936, (149565253536943 : ℚ) / 1152921504606846976⟩, ⟨(-1612666963549065 : ℚ) / 1152921504606846976, (-178467622489733 : ℚ) / 144115188075855872⟩, ⟨(-1577225450356609 : ℚ) / 1152921504606846976, (-343129236692941 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg4Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
