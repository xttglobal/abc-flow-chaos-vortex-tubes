/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState41
import ABCFlow.Leg7Data.Q3TangentState40
import ABCFlow.Leg7Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(9099640093973 : ℚ) / 288230376151711744, (21183885534339 : ℚ) / 576460752303423488⟩, ⟨(-24077337536311 : ℚ) / 1152921504606846976, (-19881430208339 : ℚ) / 1152921504606846976⟩, ⟨(24728264210421 : ℚ) / 1152921504606846976, (14356112214009 : ℚ) / 576460752303423488⟩], ![⟨(41875329969111 : ℚ) / 288230376151711744, (200026563164645 : ℚ) / 1152921504606846976⟩, ⟨(-890298855775339 : ℚ) / 1152921504606846976, (-110597254314867 : ℚ) / 144115188075855872⟩, ⟨(-317760128960141 : ℚ) / 576460752303423488, (-9264692326781 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg7Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
