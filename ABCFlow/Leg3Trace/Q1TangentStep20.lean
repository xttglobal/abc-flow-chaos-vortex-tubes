/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState21
import ABCFlow.Leg3Data.Q1TangentState20
import ABCFlow.Leg3Trace.Q1Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1084231953987 : ℚ) / 576460752303423488, (2460012094761 : ℚ) / 1152921504606846976⟩, ⟨(-148291742025 : ℚ) / 576460752303423488, (-546474423 : ℚ) / 2251799813685248⟩, ⟨(1152816046427 : ℚ) / 576460752303423488, (1265799639911 : ℚ) / 576460752303423488⟩], ![⟨(-36751253556095 : ℚ) / 576460752303423488, (-15455975156415 : ℚ) / 288230376151711744⟩, ⟨(-270605482504453 : ℚ) / 576460752303423488, (-513458371109291 : ℚ) / 1152921504606846976⟩, ⟨(-506081945869903 : ℚ) / 1152921504606846976, (-479044223404779 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg3Trace.Q1.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
