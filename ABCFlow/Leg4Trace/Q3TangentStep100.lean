/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState101
import ABCFlow.Leg4Data.Q3TangentState100
import ABCFlow.Leg4Trace.Q3Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-244449297219653 : ℚ) / 1152921504606846976, (-233339604425431 : ℚ) / 1152921504606846976⟩, ⟨(-1211037057171277 : ℚ) / 1152921504606846976, (-143694899125853 : ℚ) / 144115188075855872⟩, ⟨(-1264369632226169 : ℚ) / 1152921504606846976, (-302234239073579 : ℚ) / 288230376151711744⟩], ![⟨(-798618526273905 : ℚ) / 1152921504606846976, (-740759638479283 : ℚ) / 1152921504606846976⟩, ⟨(-4230371147118909 : ℚ) / 1152921504606846976, (-124639726723217 : ℚ) / 36028797018963968⟩, ⟨(-4307075035681889 : ℚ) / 1152921504606846976, (-2044823397113491 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg4Trace.Q3.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
