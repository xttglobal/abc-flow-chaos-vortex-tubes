/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState101
import ABCFlow.Leg4Data.Q1TangentState100
import ABCFlow.Leg4Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-30492682570485 : ℚ) / 144115188075855872, (-232703440484457 : ℚ) / 1152921504606846976⟩, ⟨(-1208130914735513 : ℚ) / 1152921504606846976, (-1146312981182549 : ℚ) / 1152921504606846976⟩, ⟨(-157686701479507 : ℚ) / 144115188075855872, (-1205681662977585 : ℚ) / 1152921504606846976⟩], ![⟨(-788160495247963 : ℚ) / 1152921504606846976, (-365175343848029 : ℚ) / 576460752303423488⟩, ⟨(-2088953914748021 : ℚ) / 576460752303423488, (-3937173266450803 : ℚ) / 1152921504606846976⟩, ⟨(-4253168967707237 : ℚ) / 1152921504606846976, (-4036558822573071 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg4Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
