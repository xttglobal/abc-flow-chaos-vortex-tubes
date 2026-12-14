/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState20
import ABCFlow.Leg6Data.Q2TangentState19
import ABCFlow.Leg6Trace.Q2Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(-4438699331193 : ℚ) / 288230376151711744, (-8646356318775 : ℚ) / 576460752303423488⟩, ⟨(-25119986712063 : ℚ) / 1152921504606846976, (-2943086423813 : ℚ) / 144115188075855872⟩, ⟨(-3789201057681 : ℚ) / 1152921504606846976, (-2614201729217 : ℚ) / 1152921504606846976⟩], ![⟨(-186709150907427 : ℚ) / 1152921504606846976, (-41694667894315 : ℚ) / 288230376151711744⟩, ⟨(362866575556993 : ℚ) / 1152921504606846976, (414821827961843 : ℚ) / 1152921504606846976⟩, ⟨(489923035864623 : ℚ) / 1152921504606846976, (556697775233853 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg6Trace.Q2.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
