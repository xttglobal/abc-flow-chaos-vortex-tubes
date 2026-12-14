/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState121
import ABCFlow.Leg7Data.Q2TangentState120
import ABCFlow.Leg7Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(26490276517067 : ℚ) / 144115188075855872, (254265686338435 : ℚ) / 1152921504606846976⟩, ⟨(6886857095881 : ℚ) / 576460752303423488, (4211634274805 : ℚ) / 72057594037927936⟩, ⟨(-368704892076069 : ℚ) / 1152921504606846976, (-41928628946201 : ℚ) / 144115188075855872⟩], ![⟨(462782395180529 : ℚ) / 576460752303423488, (1119525969245881 : ℚ) / 1152921504606846976⟩, ⟨(175751187481845 : ℚ) / 1152921504606846976, (102667107521387 : ℚ) / 288230376151711744⟩, ⟨(-758748683835001 : ℚ) / 576460752303423488, (-669098980728599 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg7Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
