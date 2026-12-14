/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState86
import ABCFlow.Leg7Data.Q1TangentState85
import ABCFlow.Leg7Trace.Q1Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(77764097605625 : ℚ) / 1152921504606846976, (97454355580421 : ℚ) / 1152921504606846976⟩, ⟨(-426556159983609 : ℚ) / 1152921504606846976, (-378105844383707 : ℚ) / 1152921504606846976⟩, ⟨(-60316322937699 : ℚ) / 144115188075855872, (-214493848546039 : ℚ) / 576460752303423488⟩], ![⟨(185255283790505 : ℚ) / 1152921504606846976, (263315272358887 : ℚ) / 1152921504606846976⟩, ⟨(-203353719857653 : ℚ) / 144115188075855872, (-1459888458643245 : ℚ) / 1152921504606846976⟩, ⟨(-763922260275603 : ℚ) / 576460752303423488, (-20614408124805 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg7Trace.Q1.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
