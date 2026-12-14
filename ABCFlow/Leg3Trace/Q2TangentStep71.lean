/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState72
import ABCFlow.Leg3Data.Q2TangentState71
import ABCFlow.Leg3Trace.Q2Step71

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step71 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step71
  inputBox := box71
  outputBox := box72
  tubeBox := ![![⟨(7776873678593 : ℚ) / 36028797018963968, (35736045236657 : ℚ) / 144115188075855872⟩, ⟨(-279825991959723 : ℚ) / 1152921504606846976, (-122649870960373 : ℚ) / 576460752303423488⟩, ⟨(51631195352855 : ℚ) / 1152921504606846976, (12232888267851 : ℚ) / 144115188075855872⟩], ![⟨(1328292843465899 : ℚ) / 1152921504606846976, (98886289507021 : ℚ) / 72057594037927936⟩, ⟨(-1842597538435027 : ℚ) / 1152921504606846976, (-49596297564623 : ℚ) / 36028797018963968⟩, ⟨(731290978980565 : ℚ) / 1152921504606846976, (502474011851283 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step71_accepted : step71.check = true := by
  apply step71.check_of_parts ABCFlow.Leg3Trace.Q2.step71_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
