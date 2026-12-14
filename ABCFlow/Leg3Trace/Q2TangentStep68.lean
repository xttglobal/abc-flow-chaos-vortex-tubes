/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState69
import ABCFlow.Leg3Data.Q2TangentState68
import ABCFlow.Leg3Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(357037962558317 : ℚ) / 1152921504606846976, (203491533064289 : ℚ) / 576460752303423488⟩, ⟨(-196603077858185 : ℚ) / 576460752303423488, (-346004385522551 : ℚ) / 1152921504606846976⟩, ⟨(187785783958075 : ℚ) / 1152921504606846976, (30330390658321 : ℚ) / 144115188075855872⟩], ![⟨(2057663632087689 : ℚ) / 1152921504606846976, (2398704676824091 : ℚ) / 1152921504606846976⟩, ⟨(-2660770069948941 : ℚ) / 1152921504606846976, (-580353243788893 : ℚ) / 288230376151711744⟩, ⟨(765566001086637 : ℚ) / 576460752303423488, (465361565296485 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg3Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
