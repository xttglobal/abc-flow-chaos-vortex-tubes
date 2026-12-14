/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState19
import ABCFlow.Leg3Data.Q2TangentState18
import ABCFlow.Leg3Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(834628757019 : ℚ) / 576460752303423488, (953468092403 : ℚ) / 576460752303423488⟩, ⟨(-43394154907 : ℚ) / 144115188075855872, (-290159502047 : ℚ) / 1152921504606846976⟩, ⟨(1924748722895 : ℚ) / 1152921504606846976, (2104137960339 : ℚ) / 1152921504606846976⟩], ![⟨(-98175664768771 : ℚ) / 1152921504606846976, (-41898325757881 : ℚ) / 576460752303423488⟩, ⟨(-121540302087825 : ℚ) / 288230376151711744, (-458534845883323 : ℚ) / 1152921504606846976⟩, ⟨(-28292154331315 : ℚ) / 72057594037927936, (-425334699340921 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg3Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
