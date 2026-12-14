/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState23
import ABCFlow.Leg2Data.Q2TangentState22
import ABCFlow.Leg2Trace.Q2Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(2992514499019 : ℚ) / 1152921504606846976, (1694880121773 : ℚ) / 576460752303423488⟩, ⟨(-210096115769 : ℚ) / 576460752303423488, (-43759553159 : ℚ) / 144115188075855872⟩, ⟨(1494531341129 : ℚ) / 576460752303423488, (3290242642459 : ℚ) / 1152921504606846976⟩], ![⟨(-13205851307503 : ℚ) / 288230376151711744, (-43073738608753 : ℚ) / 1152921504606846976⟩, ⟨(-74446032181719 : ℚ) / 144115188075855872, (-284040178127381 : ℚ) / 576460752303423488⟩, ⟨(-69656765336859 : ℚ) / 144115188075855872, (-265546466159927 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.Leg2Trace.Q2.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
