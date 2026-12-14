/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState50
import ABCFlow.Leg3Data.Q0TangentState49
import ABCFlow.Leg3Trace.Q0Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(67307135001161 : ℚ) / 576460752303423488, (78899224720189 : ℚ) / 576460752303423488⟩, ⟨(-118870591145733 : ℚ) / 1152921504606846976, (-99133874972365 : ℚ) / 1152921504606846976⟩, ⟨(96962013307601 : ℚ) / 1152921504606846976, (14349531171487 : ℚ) / 144115188075855872⟩], ![⟨(804683309408957 : ℚ) / 1152921504606846976, (950920671637233 : ℚ) / 1152921504606846976⟩, ⟨(-1221729508057359 : ℚ) / 1152921504606846976, (-69684458122545 : ℚ) / 72057594037927936⟩, ⟨(190966486447749 : ℚ) / 1152921504606846976, (169825496551579 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg3Trace.Q0.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
