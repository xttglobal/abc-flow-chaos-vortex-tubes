/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState118
import ABCFlow.Leg4Data.Q2TangentState117
import ABCFlow.Leg4Trace.Q2Step117

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step117 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step117
  inputBox := box117
  outputBox := box118
  tubeBox := ![![⟨(27797178326189 : ℚ) / 288230376151711744, (16864915595717 : ℚ) / 144115188075855872⟩, ⟨(-120506329081957 : ℚ) / 1152921504606846976, (-39840436549419 : ℚ) / 576460752303423488⟩, ⟨(-293920815073211 : ℚ) / 1152921504606846976, (-142056498769017 : ℚ) / 576460752303423488⟩], ![⟨(243351692568789 : ℚ) / 576460752303423488, (587370998290695 : ℚ) / 1152921504606846976⟩, ⟨(-375639598771285 : ℚ) / 1152921504606846976, (-207707810469567 : ℚ) / 1152921504606846976⟩, ⟨(-543479455929675 : ℚ) / 576460752303423488, (-32670754881509 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step117_accepted : step117.check = true := by
  apply step117.check_of_parts ABCFlow.Leg4Trace.Q2.step117_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
