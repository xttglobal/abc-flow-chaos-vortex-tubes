/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState99
import ABCFlow.Leg4Data.Q3TangentState98
import ABCFlow.Leg4Trace.Q3Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-62204413469875 : ℚ) / 288230376151711744, (-228963187217949 : ℚ) / 1152921504606846976⟩, ⟨(-1249761093469785 : ℚ) / 1152921504606846976, (-300484259842545 : ℚ) / 288230376151711744⟩, ⟨(-162004564757509 : ℚ) / 144115188075855872, (-1242544701641277 : ℚ) / 1152921504606846976⟩], ![⟨(-826660343102727 : ℚ) / 1152921504606846976, (-382909431199639 : ℚ) / 576460752303423488⟩, ⟨(-136407120912155 : ℚ) / 36028797018963968, (-1043145857118807 : ℚ) / 288230376151711744⟩, ⟨(-2206265983750141 : ℚ) / 576460752303423488, (-4193569825965515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg4Trace.Q3.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
