/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState80
import ABCFlow.N0ReturnData.Q3TangentState79
import ABCFlow.N0ReturnTrace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(33863466492461 : ℚ) / 288230376151711744, (148517991362097 : ℚ) / 1152921504606846976⟩, ⟨(-232079106192089 : ℚ) / 1152921504606846976, (-219555015889697 : ℚ) / 1152921504606846976⟩, ⟨(-115491303664589 : ℚ) / 576460752303423488, (-197475886973215 : ℚ) / 1152921504606846976⟩], ![⟨(231064953307957 : ℚ) / 576460752303423488, (269134811928033 : ℚ) / 576460752303423488⟩, ⟨(-1031040245219881 : ℚ) / 1152921504606846976, (-503712970701639 : ℚ) / 576460752303423488⟩, ⟨(-617938561549139 : ℚ) / 1152921504606846976, (-235993355373235 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.N0ReturnTrace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
