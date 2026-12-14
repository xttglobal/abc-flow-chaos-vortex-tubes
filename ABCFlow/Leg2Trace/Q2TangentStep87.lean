/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState88
import ABCFlow.Leg2Data.Q2TangentState87
import ABCFlow.Leg2Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(308766923763 : ℚ) / 288230376151711744, (12639787340285 : ℚ) / 576460752303423488⟩, ⟨(-517185136470971 : ℚ) / 1152921504606846976, (-453220000740209 : ℚ) / 1152921504606846976⟩, ⟨(-281559965247467 : ℚ) / 576460752303423488, (-62666800776747 : ℚ) / 144115188075855872⟩], ![⟨(-69642191337981 : ℚ) / 1152921504606846976, (10579738143609 : ℚ) / 576460752303423488⟩, ⟨(-2073089637355513 : ℚ) / 1152921504606846976, (-912609741932913 : ℚ) / 576460752303423488⟩, ⟨(-2034899712511469 : ℚ) / 1152921504606846976, (-1780167207233629 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg2Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
