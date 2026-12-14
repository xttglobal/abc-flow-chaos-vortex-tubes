/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState31
import ABCFlow.Leg2Data.Q0TangentState30
import ABCFlow.Leg2Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(8362960642937 : ℚ) / 1152921504606846976, (2396088558095 : ℚ) / 288230376151711744⟩, ⟨(-1546726076777 : ℚ) / 576460752303423488, (-2444103029289 : ℚ) / 1152921504606846976⟩, ⟨(6689353590359 : ℚ) / 1152921504606846976, (1868065881523 : ℚ) / 288230376151711744⟩], ![⟨(12532688137107 : ℚ) / 1152921504606846976, (21778369286647 : ℚ) / 1152921504606846976⟩, ⟨(-761182498843439 : ℚ) / 1152921504606846976, (-744590034348669 : ℚ) / 1152921504606846976⟩, ⟨(-344838464806181 : ℚ) / 576460752303423488, (-679316042194677 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg2Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
