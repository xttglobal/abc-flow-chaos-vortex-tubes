/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState8
import ABCFlow.Leg2Data.Q3TangentState7
import ABCFlow.Leg2Trace.Q3Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-340630840099 : ℚ) / 1152921504606846976, (-183832280881 : ℚ) / 1152921504606846976⟩, ⟨(-1728503383267 : ℚ) / 1152921504606846976, (-1602146760245 : ℚ) / 1152921504606846976⟩, ⟨(1113523714571 : ℚ) / 1152921504606846976, (1194865902075 : ℚ) / 1152921504606846976⟩], ![⟨(-166728320619229 : ℚ) / 576460752303423488, (-77728751148569 : ℚ) / 288230376151711744⟩, ⟨(-178656926124385 : ℚ) / 1152921504606846976, (-138392286483193 : ℚ) / 1152921504606846976⟩, ⟨(-18310230622149 : ℚ) / 144115188075855872, (-119702005061795 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg2Trace.Q3.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
