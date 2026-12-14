/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState69
import ABCFlow.Leg3Data.Q0TangentState68
import ABCFlow.Leg3Trace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(88904249075439 : ℚ) / 288230376151711744, (202711234986995 : ℚ) / 576460752303423488⟩, ⟨(-97927461943505 : ℚ) / 288230376151711744, (-172315617019161 : ℚ) / 576460752303423488⟩, ⟨(23316692301659 : ℚ) / 144115188075855872, (241269544057689 : ℚ) / 1152921504606846976⟩], ![⟨(1018667451881089 : ℚ) / 576460752303423488, (296979151738471 : ℚ) / 144115188075855872⟩, ⟨(-659493445035669 : ℚ) / 288230376151711744, (-2300974438555507 : ℚ) / 1152921504606846976⟩, ⟨(758577093367215 : ℚ) / 576460752303423488, (461247227696665 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg3Trace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
