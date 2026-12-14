/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState46
import ABCFlow.Leg4Data.Q0TangentState45
import ABCFlow.Leg4Trace.Q0Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(67369305123821 : ℚ) / 1152921504606846976, (78958840991617 : ℚ) / 1152921504606846976⟩, ⟨(-53872099505803 : ℚ) / 1152921504606846976, (-22371038532291 : ℚ) / 576460752303423488⟩, ⟨(5878051211971 : ℚ) / 144115188075855872, (55577540908991 : ℚ) / 1152921504606846976⟩], ![⟨(168702912362439 : ℚ) / 576460752303423488, (400885594854525 : ℚ) / 1152921504606846976⟩, ⟨(-212185899160601 : ℚ) / 288230376151711744, (-821068566846639 : ℚ) / 1152921504606846976⟩, ⟨(-293602158279385 : ℚ) / 1152921504606846976, (-216694554172341 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg4Trace.Q0.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
