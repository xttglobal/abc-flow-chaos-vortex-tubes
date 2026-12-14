/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState16
import ABCFlow.Leg4Data.Q1TangentState15
import ABCFlow.Leg4Trace.Q1Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(495760534441 : ℚ) / 576460752303423488, (1173015334155 : ℚ) / 1152921504606846976⟩, ⟨(-536832037837 : ℚ) / 1152921504606846976, (-218143091719 : ℚ) / 576460752303423488⟩, ⟨(1418710721751 : ℚ) / 1152921504606846976, (382308071661 : ℚ) / 288230376151711744⟩], ![⟨(-147289625135415 : ℚ) / 1152921504606846976, (-127767917650063 : ℚ) / 1152921504606846976⟩, ⟨(-403971857517361 : ℚ) / 1152921504606846976, (-377089215239213 : ℚ) / 1152921504606846976⟩, ⟨(-372275490236009 : ℚ) / 1152921504606846976, (-172262063658763 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg4Trace.Q1.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
