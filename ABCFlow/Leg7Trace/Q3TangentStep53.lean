/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState54
import ABCFlow.Leg7Data.Q3TangentState53
import ABCFlow.Leg7Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(17320744016557 : ℚ) / 72057594037927936, (323266220991227 : ℚ) / 1152921504606846976⟩, ⟨(-129465144302311 : ℚ) / 576460752303423488, (-6797517412101 : ℚ) / 36028797018963968⟩, ⟨(51170629828963 : ℚ) / 288230376151711744, (60248480688549 : ℚ) / 288230376151711744⟩], ![⟨(1464473158790955 : ℚ) / 1152921504606846976, (859737748970405 : ℚ) / 576460752303423488⟩, ⟨(-236384339628067 : ℚ) / 144115188075855872, (-837962356590473 : ℚ) / 576460752303423488⟩, ⟨(6054645500289 : ℚ) / 9007199254740992, (1019868532366593 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg7Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
