/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState84
import ABCFlow.Leg8Data.Q3TangentState83
import ABCFlow.Leg8Trace.Q3Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(11514383457957 : ℚ) / 144115188075855872, (27118380301699 : ℚ) / 288230376151711744⟩, ⟨(-22319966539921 : ℚ) / 72057594037927936, (-319301378310579 : ℚ) / 1152921504606846976⟩, ⟨(-406108616364587 : ℚ) / 1152921504606846976, (-45053243151447 : ℚ) / 144115188075855872⟩], ![⟨(240081573938675 : ℚ) / 1152921504606846976, (153118124353131 : ℚ) / 576460752303423488⟩, ⟨(-668529576836327 : ℚ) / 576460752303423488, (-1216246395257989 : ℚ) / 1152921504606846976⟩, ⟨(-1213158410353345 : ℚ) / 1152921504606846976, (-260140490035095 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg8Trace.Q3.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
