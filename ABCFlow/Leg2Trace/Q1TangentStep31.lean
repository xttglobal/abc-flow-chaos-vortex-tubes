/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState32
import ABCFlow.Leg2Data.Q1TangentState31
import ABCFlow.Leg2Trace.Q1Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(4788960569981 : ℚ) / 576460752303423488, (10997976249405 : ℚ) / 1152921504606846976⟩, ⟨(-242543550713 : ℚ) / 72057594037927936, (-3088693727347 : ℚ) / 1152921504606846976⟩, ⟨(7467896203557 : ℚ) / 1152921504606846976, (4185192113363 : ℚ) / 576460752303423488⟩], ![⟨(10876521999601 : ℚ) / 576460752303423488, (7970579907953 : ℚ) / 288230376151711744⟩, ⟨(-386594333790627 : ℚ) / 576460752303423488, (-758821321457825 : ℚ) / 1152921504606846976⟩, ⟨(-173129670642767 : ℚ) / 288230376151711744, (-685741893873185 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg2Trace.Q1.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
