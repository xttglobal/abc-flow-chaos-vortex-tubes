/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState173
import ABCFlow.Leg6Data.Q1TangentState172
import ABCFlow.Leg6Trace.Q1Step172

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step172 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step172
  inputBox := box172
  outputBox := box173
  tubeBox := ![![⟨(-1165750783463 : ℚ) / 18014398509481984, (-44896589394199 : ℚ) / 1152921504606846976⟩, ⟨(93409116601437 : ℚ) / 288230376151711744, (448553674498859 : ℚ) / 1152921504606846976⟩, ⟨(238720443233015 : ℚ) / 576460752303423488, (16947079805259 : ℚ) / 36028797018963968⟩], ![⟨(161867738784211 : ℚ) / 576460752303423488, (407210938504435 : ℚ) / 1152921504606846976⟩, ⟨(-1169926834014183 : ℚ) / 1152921504606846976, (-948124257097057 : ℚ) / 1152921504606846976⟩, ⟨(-1318032950096789 : ℚ) / 1152921504606846976, (-143109815829585 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step172_accepted : step172.check = true := by
  apply step172.check_of_parts ABCFlow.Leg6Trace.Q1.step172_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
