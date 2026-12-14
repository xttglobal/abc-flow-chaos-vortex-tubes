/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState74
import ABCFlow.Leg4Data.Q0TangentState73
import ABCFlow.Leg4Trace.Q0Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(247570481960103 : ℚ) / 1152921504606846976, (142085407531377 : ℚ) / 576460752303423488⟩, ⟨(-282885639133931 : ℚ) / 1152921504606846976, (-124741729743367 : ℚ) / 576460752303423488⟩, ⟨(6947701550735 : ℚ) / 288230376151711744, (75708997561897 : ℚ) / 1152921504606846976⟩], ![⟨(1119233096893479 : ℚ) / 1152921504606846976, (1337928341721005 : ℚ) / 1152921504606846976⟩, ⟨(-395930326097861 : ℚ) / 288230376151711744, (-1364820926355867 : ℚ) / 1152921504606846976⟩, ⟨(277010246369647 : ℚ) / 576460752303423488, (398887834424589 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg4Trace.Q0.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
