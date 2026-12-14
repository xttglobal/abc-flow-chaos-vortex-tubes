/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState70
import ABCFlow.Leg6Data.Q3TangentState69
import ABCFlow.Leg6Trace.Q3Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(-110939537133915 : ℚ) / 1152921504606846976, (-100009445723601 : ℚ) / 1152921504606846976⟩, ⟨(-17122280684539 : ℚ) / 144115188075855872, (-125638863641235 : ℚ) / 1152921504606846976⟩, ⟨(9315184330035 : ℚ) / 144115188075855872, (22043356726193 : ℚ) / 288230376151711744⟩], ![⟨(-488298683624473 : ℚ) / 576460752303423488, (-218496841529655 : ℚ) / 288230376151711744⟩, ⟨(-713370305452525 : ℚ) / 576460752303423488, (-662943668799707 : ℚ) / 576460752303423488⟩, ⟨(671362036278703 : ℚ) / 1152921504606846976, (821019838007669 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg6Trace.Q3.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
