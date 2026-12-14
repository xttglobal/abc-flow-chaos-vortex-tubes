/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState53
import ABCFlow.Leg3Data.Q1TangentState52
import ABCFlow.Leg3Trace.Q1Step52

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step52 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step52
  inputBox := box52
  outputBox := box53
  tubeBox := ![![⟨(215579942606889 : ℚ) / 1152921504606846976, (251436548159953 : ℚ) / 1152921504606846976⟩, ⟨(-201645189708813 : ℚ) / 1152921504606846976, (-169411552348439 : ℚ) / 1152921504606846976⟩, ⟨(159822442041103 : ℚ) / 1152921504606846976, (23513337677985 : ℚ) / 144115188075855872⟩], ![⟨(1312821404973379 : ℚ) / 1152921504606846976, (1540958488007183 : ℚ) / 1152921504606846976⟩, ⟨(-1700386859525027 : ℚ) / 1152921504606846976, (-1507798038601853 : ℚ) / 1152921504606846976⟩, ⟨(349717651574665 : ℚ) / 576460752303423488, (919494077342683 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step52_accepted : step52.check = true := by
  apply step52.check_of_parts ABCFlow.Leg3Trace.Q1.step52_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
