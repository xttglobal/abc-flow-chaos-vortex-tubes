/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState67
import ABCFlow.Leg2Data.Q3TangentState66
import ABCFlow.Leg2Trace.Q3Step66

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step66 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step66
  inputBox := box66
  outputBox := box67
  tubeBox := ![![⟨(471666869998535 : ℚ) / 1152921504606846976, (525701685137527 : ℚ) / 1152921504606846976⟩, ⟨(-504602624936621 : ℚ) / 1152921504606846976, (-454271962437343 : ℚ) / 1152921504606846976⟩, ⟨(75681472594975 : ℚ) / 288230376151711744, (360555900464289 : ℚ) / 1152921504606846976⟩], ![⟨(2669507319800881 : ℚ) / 1152921504606846976, (3021529733048167 : ℚ) / 1152921504606846976⟩, ⟨(-3276334316305169 : ℚ) / 1152921504606846976, (-2931744309102071 : ℚ) / 1152921504606846976⟩, ⟨(2126754539233479 : ℚ) / 1152921504606846976, (2457136024227507 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step66_accepted : step66.check = true := by
  apply step66.check_of_parts ABCFlow.Leg2Trace.Q3.step66_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
