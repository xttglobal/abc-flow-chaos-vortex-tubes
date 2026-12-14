/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState6
import ABCFlow.Leg3Data.Q3TangentState5
import ABCFlow.Leg3Trace.Q3Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-133304992309 : ℚ) / 288230376151711744, (-437717727697 : ℚ) / 1152921504606846976⟩, ⟨(-1737918836517 : ℚ) / 1152921504606846976, (-1691078269367 : ℚ) / 1152921504606846976⟩, ⟨(426957602989 : ℚ) / 576460752303423488, (123382207641 : ℚ) / 144115188075855872⟩], ![⟨(-364999860181117 : ℚ) / 1152921504606846976, (-43926401311657 : ℚ) / 144115188075855872⟩, ⟨(-50677677195843 : ℚ) / 576460752303423488, (-6847791676349 : ℚ) / 144115188075855872⟩, ⟨(-95647689183461 : ℚ) / 1152921504606846976, (-36976459994501 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg3Trace.Q3.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
