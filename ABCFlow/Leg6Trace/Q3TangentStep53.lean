/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState54
import ABCFlow.Leg6Data.Q3TangentState53
import ABCFlow.Leg6Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(-18964527834231 : ℚ) / 1152921504606846976, (-13273914172961 : ℚ) / 1152921504606846976⟩, ⟨(-24108070887951 : ℚ) / 576460752303423488, (-21238611787965 : ℚ) / 576460752303423488⟩, ⟨(33885510494115 : ℚ) / 1152921504606846976, (38760946559207 : ℚ) / 1152921504606846976⟩], ![⟨(-37168167606903 : ℚ) / 576460752303423488, (-10020295637469 : ℚ) / 576460752303423488⟩, ⟨(-397843386178763 : ℚ) / 1152921504606846976, (-326127103021837 : ℚ) / 1152921504606846976⟩, ⟨(540159337384137 : ℚ) / 1152921504606846976, (571863727609611 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg6Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
