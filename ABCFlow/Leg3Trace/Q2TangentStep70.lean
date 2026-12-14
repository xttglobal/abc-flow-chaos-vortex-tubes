/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState71
import ABCFlow.Leg3Data.Q2TangentState70
import ABCFlow.Leg3Trace.Q2Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(279802175549735 : ℚ) / 1152921504606846976, (80474294612133 : ℚ) / 288230376151711744⟩, ⟨(-313179104463483 : ℚ) / 1152921504606846976, (-273279370509875 : ℚ) / 1152921504606846976⟩, ⟨(93199931811439 : ℚ) / 1152921504606846976, (143165585778787 : ℚ) / 1152921504606846976⟩], ![⟨(1537687888457277 : ℚ) / 1152921504606846976, (1825503787663567 : ℚ) / 1152921504606846976⟩, ⟨(-260825682772643 : ℚ) / 144115188075855872, (-224479897664315 : ℚ) / 144115188075855872⟩, ⟨(972581866097805 : ℚ) / 1152921504606846976, (635696684722949 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg3Trace.Q2.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
