/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState44
import ABCFlow.Leg3Data.Q3TangentState43
import ABCFlow.Leg3Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(26077511023867 : ℚ) / 576460752303423488, (30502687078659 : ℚ) / 576460752303423488⟩, ⟨(-39455067353803 : ℚ) / 1152921504606846976, (-32709319997201 : ℚ) / 1152921504606846976⟩, ⟨(17912036108407 : ℚ) / 576460752303423488, (42122895057837 : ℚ) / 1152921504606846976⟩], ![⟨(297023447638747 : ℚ) / 1152921504606846976, (352784153445903 : ℚ) / 1152921504606846976⟩, ⟨(-427753724212491 : ℚ) / 576460752303423488, (-834436771090301 : ℚ) / 1152921504606846976⟩, ⟨(-382033763674061 : ℚ) / 1152921504606846976, (-157047963684939 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg3Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
