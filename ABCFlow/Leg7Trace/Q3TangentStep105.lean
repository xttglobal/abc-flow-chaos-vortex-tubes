/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState106
import ABCFlow.Leg7Data.Q3TangentState105
import ABCFlow.Leg7Trace.Q3Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-35159673817903 : ℚ) / 288230376151711744, (-13212965708801 : ℚ) / 144115188075855872⟩, ⟨(-811183370481335 : ℚ) / 1152921504606846976, (-351190553777923 : ℚ) / 576460752303423488⟩, ⟨(-27504878754607 : ℚ) / 36028797018963968, (-383651289138851 : ℚ) / 576460752303423488⟩], ![⟨(-377668336799735 : ℚ) / 1152921504606846976, (-121560278652813 : ℚ) / 576460752303423488⟩, ⟨(-2925934845839113 : ℚ) / 1152921504606846976, (-2520315415157769 : ℚ) / 1152921504606846976⟩, ⟨(-3065508424326463 : ℚ) / 1152921504606846976, (-1326502039139853 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg7Trace.Q3.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
