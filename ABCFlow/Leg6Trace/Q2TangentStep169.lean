/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState170
import ABCFlow.Leg6Data.Q2TangentState169
import ABCFlow.Leg6Trace.Q2Step169

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step169 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step169
  inputBox := box169
  outputBox := box170
  tubeBox := ![![⟨(892114895941 : ℚ) / 1152921504606846976, (37861501444709 : ℚ) / 1152921504606846976⟩, ⟨(570478080823763 : ℚ) / 1152921504606846976, (672300918835403 : ℚ) / 1152921504606846976⟩, ⟨(643293785622767 : ℚ) / 1152921504606846976, (186738673354337 : ℚ) / 288230376151711744⟩], ![⟨(32025943526911 : ℚ) / 288230376151711744, (228731665856589 : ℚ) / 1152921504606846976⟩, ⟨(-1753490460258967 : ℚ) / 1152921504606846976, (-732928456849751 : ℚ) / 576460752303423488⟩, ⟨(-1782867922142877 : ℚ) / 1152921504606846976, (-1507908182001709 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step169_accepted : step169.check = true := by
  apply step169.check_of_parts ABCFlow.Leg6Trace.Q2.step169_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
