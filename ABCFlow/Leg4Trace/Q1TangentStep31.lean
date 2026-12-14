/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState32
import ABCFlow.Leg4Data.Q1TangentState31
import ABCFlow.Leg4Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(8395767861387 : ℚ) / 1152921504606846976, (9641329853329 : ℚ) / 1152921504606846976⟩, ⟨(-1704845595267 : ℚ) / 576460752303423488, (-2715756049605 : ℚ) / 1152921504606846976⟩, ⟨(6541460587217 : ℚ) / 1152921504606846976, (916840347473 : ℚ) / 144115188075855872⟩], ![⟨(6249828934153 : ℚ) / 576460752303423488, (21131487525177 : ℚ) / 1152921504606846976⟩, ⟨(-192061963359313 : ℚ) / 288230376151711744, (-47168621335153 : ℚ) / 72057594037927936⟩, ⟨(-700236982852771 : ℚ) / 1152921504606846976, (-692665081925595 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg4Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
