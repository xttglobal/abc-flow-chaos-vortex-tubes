/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState72
import ABCFlow.Leg4Data.Q2TangentState71
import ABCFlow.Leg4Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(39261845499977 : ℚ) / 144115188075855872, (181177126592943 : ℚ) / 576460752303423488⟩, ⟨(-177463801907155 : ℚ) / 576460752303423488, (-77257304353483 : ℚ) / 288230376151711744⟩, ⟨(118451002953289 : ℚ) / 1152921504606846976, (175161272383849 : ℚ) / 1152921504606846976⟩], ![⟨(759688315491205 : ℚ) / 576460752303423488, (112956484687589 : ℚ) / 72057594037927936⟩, ⟨(-16049787406833 : ℚ) / 9007199254740992, (-1763085274749545 : ℚ) / 1152921504606846976⟩, ⟨(1012660393277151 : ℚ) / 1152921504606846976, (1310407352036629 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg4Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
