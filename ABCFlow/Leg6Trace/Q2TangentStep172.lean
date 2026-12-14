/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState173
import ABCFlow.Leg6Data.Q2TangentState172
import ABCFlow.Leg6Trace.Q2Step172

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step172 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step172
  inputBox := box172
  outputBox := box173
  tubeBox := ![![⟨(-74404409569411 : ℚ) / 1152921504606846976, (-22326222930327 : ℚ) / 576460752303423488⟩, ⟨(374341045906857 : ℚ) / 1152921504606846976, (224686811757605 : ℚ) / 576460752303423488⟩, ⟨(478014182060091 : ℚ) / 1152921504606846976, (543040621110273 : ℚ) / 1152921504606846976⟩], ![⟨(80934208448697 : ℚ) / 288230376151711744, (203762989589841 : ℚ) / 576460752303423488⟩, ⟨(-587525213756783 : ℚ) / 576460752303423488, (-476192438459997 : ℚ) / 576460752303423488⟩, ⟨(-661608125857077 : ℚ) / 576460752303423488, (-574582363004159 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step172_accepted : step172.check = true := by
  apply step172.check_of_parts ABCFlow.Leg6Trace.Q2.step172_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
