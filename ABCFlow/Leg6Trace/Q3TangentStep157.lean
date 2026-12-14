/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState158
import ABCFlow.Leg6Data.Q3TangentState157
import ABCFlow.Leg6Trace.Q3Step157

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step157 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step157
  inputBox := box157
  outputBox := box158
  tubeBox := ![![⟨(375864885389683 : ℚ) / 1152921504606846976, (203994455109105 : ℚ) / 576460752303423488⟩, ⟨(963947839288389 : ℚ) / 576460752303423488, (500592825442557 : ℚ) / 288230376151711744⟩, ⟨(1002290255904347 : ℚ) / 576460752303423488, (261027495996365 : ℚ) / 144115188075855872⟩], ![⟨(-472028315506827 : ℚ) / 576460752303423488, (-441428679526919 : ℚ) / 576460752303423488⟩, ⟨(-5054877005150061 : ℚ) / 1152921504606846976, (-4802983077126869 : ℚ) / 1152921504606846976⟩, ⟨(-4991942366774155 : ℚ) / 1152921504606846976, (-2352368800852893 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step157_accepted : step157.check = true := by
  apply step157.check_of_parts ABCFlow.Leg6Trace.Q3.step157_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
