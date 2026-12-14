/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState49
import ABCFlow.N0ReturnData.Q3TangentState48
import ABCFlow.N0ReturnTrace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(132316865958627 : ℚ) / 1152921504606846976, (19393400061597 : ℚ) / 144115188075855872⟩, ⟨(-57124664510683 : ℚ) / 576460752303423488, (-11894807021859 : ℚ) / 144115188075855872⟩, ⟨(47146285810101 : ℚ) / 576460752303423488, (55822902743807 : ℚ) / 576460752303423488⟩], ![⟨(700618054733809 : ℚ) / 1152921504606846976, (828671668089123 : ℚ) / 1152921504606846976⟩, ⟨(-568054530300343 : ℚ) / 576460752303423488, (-1048074432699677 : ℚ) / 1152921504606846976⟩, ⟨(73394140108407 : ℚ) / 1152921504606846976, (25750649642983 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.N0ReturnTrace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
