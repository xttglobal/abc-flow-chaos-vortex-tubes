/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState72
import ABCFlow.Leg3Data.Q3TangentState71
import ABCFlow.Leg3Trace.Q3Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(249340356722983 : ℚ) / 1152921504606846976, (143225874116757 : ℚ) / 576460752303423488⟩, ⟨(-280364126421903 : ℚ) / 1152921504606846976, (-61438224101681 : ℚ) / 288230376151711744⟩, ⟨(13009410310455 : ℚ) / 288230376151711744, (96043571899 : ℚ) / 1125899906842624⟩], ![⟨(1335246594592191 : ℚ) / 1152921504606846976, (795142659967715 : ℚ) / 576460752303423488⟩, ⟨(-1850816486999343 : ℚ) / 1152921504606846976, (-99635755401941 : ℚ) / 72057594037927936⟩, ⟨(734761617404555 : ℚ) / 1152921504606846976, (1009664965702289 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg3Trace.Q3.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
