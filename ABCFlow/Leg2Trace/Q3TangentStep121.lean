/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState122
import ABCFlow.Leg2Data.Q3TangentState121
import ABCFlow.Leg2Trace.Q3Step121

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step121 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step121
  inputBox := box121
  outputBox := box122
  tubeBox := ![![⟨(121975749589717 : ℚ) / 576460752303423488, (290143509515349 : ℚ) / 1152921504606846976⟩, ⟨(50487220466247 : ℚ) / 576460752303423488, (154039531153849 : ℚ) / 1152921504606846976⟩, ⟨(-373525433109851 : ℚ) / 1152921504606846976, (-165315684463059 : ℚ) / 576460752303423488⟩], ![⟨(1155127530920813 : ℚ) / 1152921504606846976, (1385913712669009 : ℚ) / 1152921504606846976⟩, ⟨(145070984361427 : ℚ) / 288230376151711744, (13090973391141 : ℚ) / 18014398509481984⟩, ⟨(-1734894783689193 : ℚ) / 1152921504606846976, (-1499454492292691 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step121_accepted : step121.check = true := by
  apply step121.check_of_parts ABCFlow.Leg2Trace.Q3.step121_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
