/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState125
import ABCFlow.Leg2Data.Q2TangentState124
import ABCFlow.Leg2Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(385826463317781 : ℚ) / 1152921504606846976, (227869258954711 : ℚ) / 576460752303423488⟩, ⟨(16242057633507 : ℚ) / 72057594037927936, (165335960959301 : ℚ) / 576460752303423488⟩, ⟨(-530348277412795 : ℚ) / 1152921504606846976, (-461211517951019 : ℚ) / 1152921504606846976⟩], ![⟨(905274363655815 : ℚ) / 576460752303423488, (1081655059270893 : ℚ) / 576460752303423488⟩, ⟨(1319172764418029 : ℚ) / 1152921504606846976, (13053765495775 : ℚ) / 9007199254740992⟩, ⟨(-1256095511407941 : ℚ) / 576460752303423488, (-2145992812714045 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg2Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
