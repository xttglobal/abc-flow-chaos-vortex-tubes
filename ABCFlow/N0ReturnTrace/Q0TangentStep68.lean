/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState69
import ABCFlow.N0ReturnData.Q0TangentState68
import ABCFlow.N0ReturnTrace.Q0Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(398016653806015 : ℚ) / 1152921504606846976, (454226922008471 : ℚ) / 1152921504606846976⟩, ⟨(-219347880830759 : ℚ) / 576460752303423488, (-48188897885755 : ℚ) / 144115188075855872⟩, ⟨(51011255904939 : ℚ) / 288230376151711744, (133017281490177 : ℚ) / 576460752303423488⟩], ![⟨(2011168112358233 : ℚ) / 1152921504606846976, (2348869467932135 : ℚ) / 1152921504606846976⟩, ⟨(-2612642542506901 : ℚ) / 1152921504606846976, (-2276027626876589 : ℚ) / 1152921504606846976⟩, ⟨(1483495272349919 : ℚ) / 1152921504606846976, (905793353243185 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.N0ReturnTrace.Q0.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
