/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.TangentState41
import ABCFlow.M0QuadraticData.TangentState40
import ABCFlow.M0QuadraticTrace.Step40

/-! Both original M0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def step40 : QuadraticTangentStepCertificate where
  position := M0QuadraticTrace.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(-38304928928157 : ℚ) / 1152921504606846976, (-32788401333813 : ℚ) / 1152921504606846976⟩, ⟨(9121296456641 : ℚ) / 576460752303423488, (11045071766145 : ℚ) / 576460752303423488⟩, ⟨(-13462416222265 : ℚ) / 576460752303423488, (-1436057781259 : ℚ) / 72057594037927936⟩], ![⟨(89000665044111 : ℚ) / 576460752303423488, (104993113299633 : ℚ) / 576460752303423488⟩, ⟨(261403357111577 : ℚ) / 576460752303423488, (571041847940051 : ℚ) / 1152921504606846976⟩, ⟨(793511682376639 : ℚ) / 1152921504606846976, (199472973138207 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts M0QuadraticTrace.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.M0QuadraticTangentTrace
