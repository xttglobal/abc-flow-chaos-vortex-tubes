/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState35
import ABCFlow.Leg4Data.Q0TangentState34
import ABCFlow.Leg4Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(6388532733205 : ℚ) / 576460752303423488, (1844514880599 : ℚ) / 144115188075855872⟩, ⟨(-405982126943 : ℚ) / 72057594037927936, (-5265117205595 : ℚ) / 1152921504606846976⟩, ⟨(72835984545 : ℚ) / 9007199254740992, (2645677703685 : ℚ) / 288230376151711744⟩], ![⟨(10093016938007 : ℚ) / 288230376151711744, (26129133616427 : ℚ) / 576460752303423488⟩, ⟨(-784642771411509 : ℚ) / 1152921504606846976, (-778379112796073 : ℚ) / 1152921504606846976⟩, ⟨(-173002812943041 : ℚ) / 288230376151711744, (-681921894425249 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg4Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
