/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState46
import ABCFlow.Leg7Data.Q1TangentState45
import ABCFlow.Leg7Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(78603729850243 : ℚ) / 1152921504606846976, (11502384090279 : ℚ) / 144115188075855872⟩, ⟨(-30676192042115 : ℚ) / 576460752303423488, (-25475966560961 : ℚ) / 576460752303423488⟩, ⟨(53915018141511 : ℚ) / 1152921504606846976, (15895667920009 : ℚ) / 288230376151711744⟩], ![⟨(390584082707033 : ℚ) / 1152921504606846976, (463181958402425 : ℚ) / 1152921504606846976⟩, ⟨(-121800991543879 : ℚ) / 144115188075855872, (-941526969266225 : ℚ) / 1152921504606846976⟩, ⟨(-347799791522819 : ℚ) / 1152921504606846976, (-262910462455399 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg7Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
