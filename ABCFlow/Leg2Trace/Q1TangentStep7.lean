/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState8
import ABCFlow.Leg2Data.Q1TangentState7
import ABCFlow.Leg2Trace.Q1Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-340633000751 : ℚ) / 1152921504606846976, (-22980417487 : ℚ) / 144115188075855872⟩, ⟨(-1728452930897 : ℚ) / 1152921504606846976, (-801039084267 : ℚ) / 576460752303423488⟩, ⟨(1113698058293 : ℚ) / 1152921504606846976, (597533613587 : ℚ) / 576460752303423488⟩], ![⟨(-41686516667633 : ℚ) / 144115188075855872, (-310954676470093 : ℚ) / 1152921504606846976⟩, ⟨(-178672704745491 : ℚ) / 1152921504606846976, (-4325158019315 : ℚ) / 36028797018963968⟩, ⟨(-146387150551269 : ℚ) / 1152921504606846976, (-119612099574365 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg2Trace.Q1.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
