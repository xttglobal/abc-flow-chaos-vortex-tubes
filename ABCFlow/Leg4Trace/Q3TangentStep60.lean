/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState61
import ABCFlow.Leg4Data.Q3TangentState60
import ABCFlow.Leg4Trace.Q3Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(148661559590893 : ℚ) / 288230376151711744, (651190898828467 : ℚ) / 1152921504606846976⟩, ⟨(-37084174898051 : ℚ) / 72057594037927936, (-66880908119535 : ℚ) / 144115188075855872⟩, ⟨(117181396577923 : ℚ) / 288230376151711744, (514731535636863 : ℚ) / 1152921504606846976⟩], ![⟨(404757582773903 : ℚ) / 144115188075855872, (1779729143387733 : ℚ) / 576460752303423488⟩, ⟨(-1821248124089007 : ℚ) / 576460752303423488, (-3315450782002405 : ℚ) / 1152921504606846976⟩, ⟨(1302259314410539 : ℚ) / 576460752303423488, (2913640466944799 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg4Trace.Q3.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
