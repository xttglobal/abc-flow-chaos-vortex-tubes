/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState79
import ABCFlow.Leg3Data.Q3TangentState78
import ABCFlow.Leg3Trace.Q3Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(65235678612119 : ℚ) / 576460752303423488, (143171206563305 : ℚ) / 1152921504606846976⟩, ⟨(-192622335956683 : ℚ) / 1152921504606846976, (-23326385775627 : ℚ) / 144115188075855872⟩, ⟨(-170343619976099 : ℚ) / 1152921504606846976, (-141126981018865 : ℚ) / 1152921504606846976⟩], ![⟨(529490680272975 : ℚ) / 1152921504606846976, (154057560035873 : ℚ) / 288230376151711744⟩, ⟨(-514013431985347 : ℚ) / 576460752303423488, (-988203606454427 : ℚ) / 1152921504606846976⟩, ⟨(-458231857509845 : ℚ) / 1152921504606846976, (-308395819245559 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg3Trace.Q3.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
