/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState128
import ABCFlow.Leg7Data.Q3TangentState127
import ABCFlow.Leg7Trace.Q3Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(304015818087145 : ℚ) / 576460752303423488, (86561874059047 : ℚ) / 144115188075855872⟩, ⟨(57172159120829 : ℚ) / 144115188075855872, (268598001020981 : ℚ) / 576460752303423488⟩, ⟨(-388277113627601 : ℚ) / 576460752303423488, (-346437281091313 : ℚ) / 576460752303423488⟩], ![⟨(2608915467512815 : ℚ) / 1152921504606846976, (3016739994578757 : ℚ) / 1152921504606846976⟩, ⟨(258244997387685 : ℚ) / 144115188075855872, (2446313652668281 : ℚ) / 1152921504606846976⟩, ⟨(-424203998720623 : ℚ) / 144115188075855872, (-1487179087092157 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg7Trace.Q3.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
