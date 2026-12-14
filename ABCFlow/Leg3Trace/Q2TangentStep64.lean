/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState65
import ABCFlow.Leg3Data.Q2TangentState64
import ABCFlow.Leg3Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(542705629471009 : ℚ) / 1152921504606846976, (291114759867199 : ℚ) / 576460752303423488⟩, ⟨(-551937194535479 : ℚ) / 1152921504606846976, (-259071256322415 : ℚ) / 576460752303423488⟩, ⟨(391008540812593 : ℚ) / 1152921504606846976, (108132413028487 : ℚ) / 288230376151711744⟩], ![⟨(3306682942536645 : ℚ) / 1152921504606846976, (1791896954419795 : ℚ) / 576460752303423488⟩, ⟨(-237307244232667 : ℚ) / 72057594037927936, (-3544478249319171 : ℚ) / 1152921504606846976⟩, ⟨(2726915869192927 : ℚ) / 1152921504606846976, (2965833286602367 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg3Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
