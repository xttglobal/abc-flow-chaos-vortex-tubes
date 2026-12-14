/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState114
import ABCFlow.Leg6Data.Q0TangentState113
import ABCFlow.Leg6Trace.Q0Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(-429946309318281 : ℚ) / 1152921504606846976, (-368054398527703 : ℚ) / 1152921504606846976⟩, ⟨(250274658711939 : ℚ) / 1152921504606846976, (153534209398721 : ℚ) / 576460752303423488⟩, ⟨(-338922183161455 : ℚ) / 1152921504606846976, (-293846322695957 : ℚ) / 1152921504606846976⟩], ![⟨(395778417225765 : ℚ) / 288230376151711744, (233323993228427 : ℚ) / 144115188075855872⟩, ⟨(-535348860640849 : ℚ) / 288230376151711744, (-1902074227826117 : ℚ) / 1152921504606846976⟩, ⟨(388890317716595 : ℚ) / 576460752303423488, (264364877538443 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg6Trace.Q0.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
