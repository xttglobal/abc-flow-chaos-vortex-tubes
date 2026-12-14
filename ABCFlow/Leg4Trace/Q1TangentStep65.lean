/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState66
import ABCFlow.Leg4Data.Q1TangentState65
import ABCFlow.Leg4Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(612389226732993 : ℚ) / 1152921504606846976, (656699627376749 : ℚ) / 1152921504606846976⟩, ⟨(-39110503343251 : ℚ) / 72057594037927936, (-587701209573123 : ℚ) / 1152921504606846976⟩, ⟨(113547432846903 : ℚ) / 288230376151711744, (62573824619459 : ℚ) / 144115188075855872⟩], ![⟨(3253850914181257 : ℚ) / 1152921504606846976, (881273256705489 : ℚ) / 288230376151711744⟩, ⟨(-3729614000201031 : ℚ) / 1152921504606846976, (-870314296925791 : ℚ) / 288230376151711744⟩, ⟨(2737845840025185 : ℚ) / 1152921504606846976, (2973386741517563 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg4Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
