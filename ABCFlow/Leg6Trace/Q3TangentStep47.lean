/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState48
import ABCFlow.Leg6Data.Q3TangentState47
import ABCFlow.Leg6Trace.Q3Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(1286812656831 : ℚ) / 288230376151711744, (7456315131171 : ℚ) / 1152921504606846976⟩, ⟨(-26124598345149 : ℚ) / 1152921504606846976, (-6170956552107 : ℚ) / 288230376151711744⟩, ⟨(7958522527177 : ℚ) / 576460752303423488, (18019954055113 : ℚ) / 1152921504606846976⟩], ![⟨(71146115393199 : ℚ) / 576460752303423488, (158401171104949 : ℚ) / 1152921504606846976⟩, ⟨(-29395379183791 : ℚ) / 576460752303423488, (-823092393579 : ℚ) / 72057594037927936⟩, ⟨(487566636870021 : ℚ) / 1152921504606846976, (250354507997175 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg6Trace.Q3.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
