/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState147
import ABCFlow.Leg6Data.Q2TangentState146
import ABCFlow.Leg6Trace.Q2Step146

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step146 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step146
  inputBox := box146
  outputBox := box147
  tubeBox := ![![⟨(-52961118978921 : ℚ) / 576460752303423488, (-71969509004789 : ℚ) / 1152921504606846976⟩, ⟨(633980544806693 : ℚ) / 1152921504606846976, (725179017591305 : ℚ) / 1152921504606846976⟩, ⟨(364442335061769 : ℚ) / 576460752303423488, (821301174667045 : ℚ) / 1152921504606846976⟩], ![⟨(-528704264903 : ℚ) / 576460752303423488, (91810242190989 : ℚ) / 1152921504606846976⟩, ⟨(-246975920301947 : ℚ) / 144115188075855872, (-1737492226740051 : ℚ) / 1152921504606846976⟩, ⟨(-1770684238918935 : ℚ) / 1152921504606846976, (-1501282638853065 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step146_accepted : step146.check = true := by
  apply step146.check_of_parts ABCFlow.Leg6Trace.Q2.step146_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
