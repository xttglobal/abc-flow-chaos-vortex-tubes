/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState58
import ABCFlow.Leg6Data.Q1TangentState57
import ABCFlow.Leg6Trace.Q1Step57

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step57 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step57
  inputBox := box57
  outputBox := box58
  tubeBox := ![![⟨(-51912820949943 : ℚ) / 1152921504606846976, (-41924890165869 : ℚ) / 1152921504606846976⟩, ⟨(-82637809081225 : ℚ) / 1152921504606846976, (-18034730596713 : ℚ) / 288230376151711744⟩, ⟨(58265399748175 : ℚ) / 1152921504606846976, (66629821445135 : ℚ) / 1152921504606846976⟩], ![⟨(-194161250634763 : ℚ) / 576460752303423488, (-145874429905679 : ℚ) / 576460752303423488⟩, ⟨(-781160455050853 : ℚ) / 1152921504606846976, (-83382825037629 : ℚ) / 144115188075855872⟩, ⟨(716233240866489 : ℚ) / 1152921504606846976, (392209036577993 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step57_accepted : step57.check = true := by
  apply step57.check_of_parts ABCFlow.Leg6Trace.Q1.step57_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
