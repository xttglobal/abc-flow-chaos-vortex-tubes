/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState88
import ABCFlow.Leg2Data.Q0TangentState87
import ABCFlow.Leg2Trace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(797613531563 : ℚ) / 1152921504606846976, (24848271249217 : ℚ) / 1152921504606846976⟩, ⟨(-517417804841331 : ℚ) / 1152921504606846976, (-14169557086587 : ℚ) / 36028797018963968⟩, ⟨(-140808080248449 : ℚ) / 288230376151711744, (-501441642738925 : ℚ) / 1152921504606846976⟩], ![⟨(-71097700444009 : ℚ) / 1152921504606846976, (18931931344917 : ℚ) / 1152921504606846976⟩, ⟨(-1028893192656169 : ℚ) / 576460752303423488, (-1811775794773451 : ℚ) / 1152921504606846976⟩, ⟨(-2018332492298167 : ℚ) / 1152921504606846976, (-882765713255575 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg2Trace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
