/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState32
import ABCFlow.Leg6Data.Q3TangentState31
import ABCFlow.Leg6Trace.Q3Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(3217533093679 : ℚ) / 576460752303423488, (2309838266455 : ℚ) / 288230376151711744⟩, ⟨(-42271206542597 : ℚ) / 1152921504606846976, (-20600695442243 : ℚ) / 576460752303423488⟩, ⟨(-18868790842779 : ℚ) / 1152921504606846976, (-17274197012865 : ℚ) / 1152921504606846976⟩], ![⟨(-122449098025377 : ℚ) / 576460752303423488, (-102091049150461 : ℚ) / 576460752303423488⟩, ⟨(1082715922845635 : ℚ) / 1152921504606846976, (1127062960890099 : ℚ) / 1152921504606846976⟩, ⟨(40962405500875 : ℚ) / 36028797018963968, (1352453666385633 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg6Trace.Q3.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
