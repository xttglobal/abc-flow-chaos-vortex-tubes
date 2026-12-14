/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState186
import ABCFlow.Leg6Data.Q1TangentState185
import ABCFlow.Leg6Trace.Q1Step185

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step185 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step185
  inputBox := box185
  outputBox := box186
  tubeBox := ![![⟨(-681020398083169 : ℚ) / 1152921504606846976, (-553727632401823 : ℚ) / 1152921504606846976⟩, ⟨(-471470003125629 : ℚ) / 1152921504606846976, (-172809902014137 : ℚ) / 576460752303423488⟩, ⟨(658780411825635 : ℚ) / 1152921504606846976, (196726896906723 : ℚ) / 288230376151711744⟩], ![⟨(1757744548474125 : ℚ) / 1152921504606846976, (2236380183369865 : ℚ) / 1152921504606846976⟩, ⟨(593770764146959 : ℚ) / 576460752303423488, (1651612473519169 : ℚ) / 1152921504606846976⟩, ⟨(-628013753880401 : ℚ) / 288230376151711744, (-249766280422697 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step185_accepted : step185.check = true := by
  apply step185.check_of_parts ABCFlow.Leg6Trace.Q1.step185_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
