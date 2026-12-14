/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState97
import ABCFlow.Leg2Data.Q1TangentState96
import ABCFlow.Leg2Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-238002740451073 : ℚ) / 1152921504606846976, (-54589194378425 : ℚ) / 288230376151711744⟩, ⟨(-1139276594205943 : ℚ) / 1152921504606846976, (-1094015732371067 : ℚ) / 1152921504606846976⟩, ⟨(-1184284401409819 : ℚ) / 1152921504606846976, (-70861434240035 : ℚ) / 72057594037927936⟩], ![⟨(-871567918048293 : ℚ) / 1152921504606846976, (-807794829124027 : ℚ) / 1152921504606846976⟩, ⟨(-68753490037073 : ℚ) / 18014398509481984, (-262926698240981 : ℚ) / 72057594037927936⟩, ⟨(-4441317551343711 : ℚ) / 1152921504606846976, (-527545876789483 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg2Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
