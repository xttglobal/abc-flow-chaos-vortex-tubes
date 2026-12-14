/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState17
import ABCFlow.Leg7Data.Q0TangentState16
import ABCFlow.Leg7Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(1444594140393 : ℚ) / 1152921504606846976, (26237968003 : ℚ) / 18014398509481984⟩, ⟨(-595200528951 : ℚ) / 1152921504606846976, (-244817755259 : ℚ) / 576460752303423488⟩, ⟨(1862977278755 : ℚ) / 1152921504606846976, (2018628097667 : ℚ) / 1152921504606846976⟩], ![⟨(-63796443665723 : ℚ) / 576460752303423488, (-109990702998091 : ℚ) / 1152921504606846976⟩, ⟨(-436533169849735 : ℚ) / 1152921504606846976, (-203831618127753 : ℚ) / 576460752303423488⟩, ⟨(-410979871387343 : ℚ) / 1152921504606846976, (-191221404695437 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg7Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
