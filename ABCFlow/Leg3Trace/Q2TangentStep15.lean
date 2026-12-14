/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState16
import ABCFlow.Leg3Data.Q2TangentState15
import ABCFlow.Leg3Trace.Q2Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(527553287751 : ℚ) / 576460752303423488, (623912724291 : ℚ) / 576460752303423488⟩, ⟨(-283430484887 : ℚ) / 576460752303423488, (-459575321343 : ℚ) / 1152921504606846976⟩, ⟨(1512511908023 : ℚ) / 1152921504606846976, (1630204753677 : ℚ) / 1152921504606846976⟩], ![⟨(-146444758165933 : ℚ) / 1152921504606846976, (-15846587219063 : ℚ) / 144115188075855872⟩, ⟨(-101064606377845 : ℚ) / 288230376151711744, (-377429544680829 : ℚ) / 1152921504606846976⟩, ⟨(-371034788216205 : ℚ) / 1152921504606846976, (-171682887329485 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg3Trace.Q2.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
