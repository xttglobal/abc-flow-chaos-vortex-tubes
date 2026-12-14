/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState77
import ABCFlow.Leg2Data.Q3TangentState76
import ABCFlow.Leg2Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(40115244653379 : ℚ) / 288230376151711744, (22240469539013 : ℚ) / 144115188075855872⟩, ⟨(-100988043097337 : ℚ) / 576460752303423488, (-193759441166107 : ℚ) / 1152921504606846976⟩, ⟨(-124109087362433 : ℚ) / 1152921504606846976, (-91064326931701 : ℚ) / 1152921504606846976⟩], ![⟨(670112681177331 : ℚ) / 1152921504606846976, (785561328460633 : ℚ) / 1152921504606846976⟩, ⟨(-1117786594023851 : ℚ) / 1152921504606846976, (-1029644493693721 : ℚ) / 1152921504606846976⟩, ⟨(-195224918804081 : ℚ) / 1152921504606846976, (-27473036258697 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg2Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
