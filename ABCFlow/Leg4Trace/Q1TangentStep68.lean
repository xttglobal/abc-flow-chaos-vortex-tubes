/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState69
import ABCFlow.Leg4Data.Q1TangentState68
import ABCFlow.Leg4Trace.Q1Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(454221187273313 : ℚ) / 1152921504606846976, (511739672073143 : ℚ) / 1152921504606846976⟩, ⟨(-495911708177151 : ℚ) / 1152921504606846976, (-110391302585969 : ℚ) / 288230376151711744⟩, ⟨(283592781317199 : ℚ) / 1152921504606846976, (346176833389155 : ℚ) / 1152921504606846976⟩], ![⟨(582742023988637 : ℚ) / 288230376151711744, (334236545601257 : ℚ) / 144115188075855872⟩, ⟨(-2922010314785001 : ℚ) / 1152921504606846976, (-1290826080371131 : ℚ) / 576460752303423488⟩, ⟨(1862985468874389 : ℚ) / 1152921504606846976, (548540242452319 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg4Trace.Q1.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
