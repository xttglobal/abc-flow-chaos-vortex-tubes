/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState59
import ABCFlow.Leg3Data.Q0TangentState58
import ABCFlow.Leg3Trace.Q0Step58

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step58 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step58
  inputBox := box58
  outputBox := box59
  tubeBox := ![![⟨(485457026191815 : ℚ) / 1152921504606846976, (538285043781423 : ℚ) / 1152921504606846976⟩, ⟨(-239938764687665 : ℚ) / 576460752303423488, (-26688457773319 : ℚ) / 72057594037927936⟩, ⟨(46814416843225 : ℚ) / 144115188075855872, (208396943978617 : ℚ) / 576460752303423488⟩], ![⟨(1500035761907573 : ℚ) / 576460752303423488, (3339216280412675 : ℚ) / 1152921504606846976⟩, ⟨(-1703229401867033 : ℚ) / 576460752303423488, (-767907776778203 : ℚ) / 288230376151711744⟩, ⟨(2315754593665855 : ℚ) / 1152921504606846976, (659160216333661 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step58_accepted : step58.check = true := by
  apply step58.check_of_parts ABCFlow.Leg3Trace.Q0.step58_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
