/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState96
import ABCFlow.Leg2Data.Q2TangentState95
import ABCFlow.Leg2Trace.Q2Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-227302391697723 : ℚ) / 1152921504606846976, (-25101583244225 : ℚ) / 144115188075855872⟩, ⟨(-563285560723351 : ℚ) / 576460752303423488, (-528665367471843 : ℚ) / 576460752303423488⟩, ⟨(-1164936978898895 : ℚ) / 1152921504606846976, (-4268054476175 : ℚ) / 4503599627370496⟩], ![⟨(-851103697602257 : ℚ) / 1152921504606846976, (-760744853463091 : ℚ) / 1152921504606846976⟩, ⟨(-2185536436806245 : ℚ) / 576460752303423488, (-1021575970407757 : ℚ) / 288230376151711744⟩, ⟨(-4381054585684437 : ℚ) / 1152921504606846976, (-4076321668338625 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg2Trace.Q2.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
