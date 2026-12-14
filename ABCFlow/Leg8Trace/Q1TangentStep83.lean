/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState84
import ABCFlow.Leg8Data.Q1TangentState83
import ABCFlow.Leg8Trace.Q1Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(11457402150795 : ℚ) / 144115188075855872, (13502076940291 : ℚ) / 144115188075855872⟩, ⟨(-178590960350583 : ℚ) / 576460752303423488, (-319306887808603 : ℚ) / 1152921504606846976⟩, ⟨(-203104047447527 : ℚ) / 576460752303423488, (-360540904851983 : ℚ) / 1152921504606846976⟩], ![⟨(236093092048737 : ℚ) / 1152921504606846976, (301711956509279 : ℚ) / 1152921504606846976⟩, ⟨(-1327079034913117 : ℚ) / 1152921504606846976, (-603535399208371 : ℚ) / 576460752303423488⟩, ⟨(-1202843558758481 : ℚ) / 1152921504606846976, (-1031605957501609 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg8Trace.Q1.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
