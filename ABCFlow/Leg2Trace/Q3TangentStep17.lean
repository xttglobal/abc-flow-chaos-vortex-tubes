/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState18
import ABCFlow.Leg2Data.Q3TangentState17
import ABCFlow.Leg2Trace.Q3Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1558672549515 : ℚ) / 1152921504606846976, (896604532859 : ℚ) / 576460752303423488⟩, ⟨(-216094016073 : ℚ) / 576460752303423488, (-175899697693 : ℚ) / 576460752303423488⟩, ⟨(474617418347 : ℚ) / 288230376151711744, (2068173129145 : ℚ) / 1152921504606846976⟩], ![⟨(-28113057944875 : ℚ) / 288230376151711744, (-96431810100287 : ℚ) / 1152921504606846976⟩, ⟨(-57339632725721 : ℚ) / 144115188075855872, (-215656127839361 : ℚ) / 576460752303423488⟩, ⟨(-425466352913659 : ℚ) / 1152921504606846976, (-99516221861359 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg2Trace.Q3.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
