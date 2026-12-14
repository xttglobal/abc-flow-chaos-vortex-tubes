/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState107
import ABCFlow.Leg6Data.Q2TangentState106
import ABCFlow.Leg6Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-72320679331891 : ℚ) / 576460752303423488, (-61679539879233 : ℚ) / 576460752303423488⟩, ⟨(7927305525529 : ℚ) / 288230376151711744, (50503191135211 : ℚ) / 1152921504606846976⟩, ⟨(-142418799155705 : ℚ) / 1152921504606846976, (-129712814382717 : ℚ) / 1152921504606846976⟩], ![⟨(506143870703557 : ℚ) / 1152921504606846976, (601533592406009 : ℚ) / 1152921504606846976⟩, ⟨(-604934947052915 : ℚ) / 576460752303423488, (-580990510599745 : ℚ) / 576460752303423488⟩, ⟨(-24495512168261 : ℚ) / 72057594037927936, (-138364904575355 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg6Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
