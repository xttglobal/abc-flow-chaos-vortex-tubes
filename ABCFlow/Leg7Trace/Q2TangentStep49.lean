/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState50
import ABCFlow.Leg7Data.Q2TangentState49
import ABCFlow.Leg7Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(73852375344445 : ℚ) / 576460752303423488, (43301244488147 : ℚ) / 288230376151711744⟩, ⟨(-127477210105023 : ℚ) / 1152921504606846976, (-26550080296653 : ℚ) / 288230376151711744⟩, ⟨(3276498952929 : ℚ) / 36028797018963968, (124207418243697 : ℚ) / 1152921504606846976⟩], ![⟨(761699518031621 : ℚ) / 1152921504606846976, (901075074308277 : ℚ) / 1152921504606846976⟩, ⟨(-1240843929476693 : ℚ) / 1152921504606846976, (-71587861904107 : ℚ) / 72057594037927936⟩, ⟨(33922864307765 : ℚ) / 576460752303423488, (106075356624401 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg7Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
