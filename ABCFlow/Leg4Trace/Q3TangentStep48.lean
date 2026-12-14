/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState49
import ABCFlow.Leg4Data.Q3TangentState48
import ABCFlow.Leg4Trace.Q3Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(108305757346861 : ℚ) / 1152921504606846976, (63561304889687 : ℚ) / 576460752303423488⟩, ⟨(-93210813003815 : ℚ) / 1152921504606846976, (-77588816106799 : ℚ) / 1152921504606846976⟩, ⟨(19415410877925 : ℚ) / 288230376151711744, (92104875756315 : ℚ) / 1152921504606846976⟩], ![⟨(563263512398061 : ℚ) / 1152921504606846976, (667715023059647 : ℚ) / 1152921504606846976⟩, ⟨(-501620305467865 : ℚ) / 576460752303423488, (-936854939535885 : ℚ) / 1152921504606846976⟩, ⟨(-30868025168407 : ℚ) / 1152921504606846976, (20648073065823 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg4Trace.Q3.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
