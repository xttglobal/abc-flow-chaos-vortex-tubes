/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState39
import ABCFlow.Leg3Data.Q2TangentState38
import ABCFlow.Leg3Trace.Q2Step38

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step38 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step38
  inputBox := box38
  outputBox := box39
  tubeBox := ![![⟨(12157871981705 : ℚ) / 576460752303423488, (28266317407897 : ℚ) / 1152921504606846976⟩, ⟨(-7655157503201 : ℚ) / 576460752303423488, (-12586633807429 : ℚ) / 1152921504606846976⟩, ⟨(16811129098903 : ℚ) / 1152921504606846976, (19419636886543 : ℚ) / 1152921504606846976⟩], ![⟨(61600580738607 : ℚ) / 576460752303423488, (148333228496481 : ℚ) / 1152921504606846976⟩, ⟨(-401714803207709 : ℚ) / 576460752303423488, (-800414876105583 : ℚ) / 1152921504606846976⟩, ⟨(-608337237077439 : ℚ) / 1152921504606846976, (-575435104079097 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step38_accepted : step38.check = true := by
  apply step38.check_of_parts ABCFlow.Leg3Trace.Q2.step38_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
