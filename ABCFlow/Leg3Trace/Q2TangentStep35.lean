/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState36
import ABCFlow.Leg3Data.Q2TangentState35
import ABCFlow.Leg3Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(1956187802391 : ℚ) / 144115188075855872, (18103780923633 : ℚ) / 1152921504606846976⟩, ⟨(-8451130803973 : ℚ) / 1152921504606846976, (-3439258476829 : ℚ) / 576460752303423488⟩, ⟨(5609115212841 : ℚ) / 576460752303423488, (12785705118583 : ℚ) / 1152921504606846976⟩], ![⟨(67832220027703 : ℚ) / 1152921504606846976, (5250927999335 : ℚ) / 72057594037927936⟩, ⟨(-199415139027521 : ℚ) / 288230376151711744, (-791876508762705 : ℚ) / 1152921504606846976⟩, ⟨(-84051816077677 : ℚ) / 144115188075855872, (-327932397226925 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg3Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
