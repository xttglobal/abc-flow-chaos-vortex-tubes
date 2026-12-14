/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState86
import ABCFlow.Leg7Data.Q0TangentState85
import ABCFlow.Leg7Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(38747025141277 : ℚ) / 576460752303423488, (97186599405919 : ℚ) / 1152921504606846976⟩, ⟨(-426634927750879 : ℚ) / 1152921504606846976, (-378151973088169 : ℚ) / 1152921504606846976⟩, ⟨(-482595396065431 : ℚ) / 1152921504606846976, (-107263981667385 : ℚ) / 288230376151711744⟩], ![⟨(183117699577503 : ℚ) / 1152921504606846976, (260818883026251 : ℚ) / 1152921504606846976⟩, ⟨(-809991308851373 : ℚ) / 576460752303423488, (-1453695905286379 : ℚ) / 1152921504606846976⟩, ⟨(-760254441309589 : ℚ) / 576460752303423488, (-656449375482265 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg7Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
