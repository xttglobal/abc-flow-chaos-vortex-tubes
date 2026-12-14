/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState85
import ABCFlow.Leg3Data.Q2TangentState84
import ABCFlow.Leg3Trace.Q2Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(30885918262181 : ℚ) / 576460752303423488, (76654995861123 : ℚ) / 1152921504606846976⟩, ⟨(-327730186267641 : ℚ) / 1152921504606846976, (-72684675209629 : ℚ) / 288230376151711744⟩, ⟨(-185885996249589 : ℚ) / 576460752303423488, (-330742133276921 : ℚ) / 1152921504606846976⟩], ![⟨(175529143951353 : ℚ) / 1152921504606846976, (243330741484221 : ℚ) / 1152921504606846976⟩, ⟨(-359609743266089 : ℚ) / 288230376151711744, (-1293659797350887 : ℚ) / 1152921504606846976⟩, ⟨(-676547326776409 : ℚ) / 576460752303423488, (-1170297669235175 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg3Trace.Q2.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
