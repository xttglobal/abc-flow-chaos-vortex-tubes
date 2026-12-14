/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState40
import ABCFlow.Leg3Data.Q3TangentState39
import ABCFlow.Leg3Trace.Q3Step39

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step39 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step39
  inputBox := box39
  outputBox := box40
  tubeBox := ![![⟨(7060013634095 : ℚ) / 288230376151711744, (8218826678973 : ℚ) / 288230376151711744⟩, ⟨(-9276116733765 : ℚ) / 576460752303423488, (-15287654922883 : ℚ) / 1152921504606846976⟩, ⟨(19399785645553 : ℚ) / 1152921504606846976, (2812949984097 : ℚ) / 144115188075855872⟩], ![⟨(18529550083013 : ℚ) / 144115188075855872, (177633732753343 : ℚ) / 1152921504606846976⟩, ⟨(-100948593478573 : ℚ) / 144115188075855872, (-200836859034901 : ℚ) / 288230376151711744⟩, ⟨(-36019701669747 : ℚ) / 72057594037927936, (-134348929293147 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step39_accepted : step39.check = true := by
  apply step39.check_of_parts ABCFlow.Leg3Trace.Q3.step39_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
