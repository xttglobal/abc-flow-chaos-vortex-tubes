/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState65
import ABCFlow.Leg2Data.Q1TangentState64
import ABCFlow.Leg2Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(567752826508029 : ℚ) / 1152921504606846976, (305339856134739 : ℚ) / 576460752303423488⟩, ⟨(-289543157217899 : ℚ) / 576460752303423488, (-271052216605513 : ℚ) / 576460752303423488⟩, ⟨(203137964145899 : ℚ) / 576460752303423488, (451331423544551 : ℚ) / 1152921504606846976⟩], ![⟨(1634427648827407 : ℚ) / 576460752303423488, (3552875975599327 : ℚ) / 1152921504606846976⟩, ⟨(-3770048200822101 : ℚ) / 1152921504606846976, (-3509839417673829 : ℚ) / 1152921504606846976⟩, ⟨(2689296136403603 : ℚ) / 1152921504606846976, (1467629256018355 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg2Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
