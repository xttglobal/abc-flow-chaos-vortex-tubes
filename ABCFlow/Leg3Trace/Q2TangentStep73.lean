/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState74
import ABCFlow.Leg3Data.Q2TangentState73
import ABCFlow.Leg3Trace.Q2Step73

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step73 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step73
  inputBox := box73
  outputBox := box74
  tubeBox := ![![⟨(200481327946247 : ℚ) / 1152921504606846976, (113918271212205 : ℚ) / 576460752303423488⟩, ⟨(-114531219231501 : ℚ) / 576460752303423488, (-51418188164893 : ℚ) / 288230376151711744⟩, ⟨(-10715580471491 : ℚ) / 576460752303423488, (17536850453077 : ℚ) / 1152921504606846976⟩], ![⟨(499495906704869 : ℚ) / 576460752303423488, (1188124551833467 : ℚ) / 1152921504606846976⟩, ⟨(-1456627047913723 : ℚ) / 1152921504606846976, (-1272790838546525 : ℚ) / 1152921504606846976⟩, ⟨(317813853001849 : ℚ) / 1152921504606846976, (541402018592815 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step73_accepted : step73.check = true := by
  apply step73.check_of_parts ABCFlow.Leg3Trace.Q2.step73_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
