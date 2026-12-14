/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState106
import ABCFlow.Leg7Data.Q1TangentState105
import ABCFlow.Leg7Trace.Q1Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-139728615422409 : ℚ) / 1152921504606846976, (-52447985208569 : ℚ) / 576460752303423488⟩, ⟨(-807523863669793 : ℚ) / 1152921504606846976, (-349574897808639 : ℚ) / 576460752303423488⟩, ⟨(-219077313768899 : ℚ) / 288230376151711744, (-190970303914991 : ℚ) / 288230376151711744⟩], ![⟨(-370045837086205 : ℚ) / 1152921504606846976, (-237096710053835 : ℚ) / 1152921504606846976⟩, ⟨(-2886643864555009 : ℚ) / 1152921504606846976, (-1243092167644779 : ℚ) / 576460752303423488⟩, ⟨(-3023767606029937 : ℚ) / 1152921504606846976, (-2616564575008445 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg7Trace.Q1.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
