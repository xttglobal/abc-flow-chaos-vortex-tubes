/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState48
import ABCFlow.Leg4Data.Q2TangentState47
import ABCFlow.Leg4Trace.Q2Step47

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step47 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step47
  inputBox := box47
  outputBox := box48
  tubeBox := ![![⟨(92402838897689 : ℚ) / 1152921504606846976, (108426135055229 : ℚ) / 1152921504606846976⟩, ⟨(-77702479728457 : ℚ) / 1152921504606846976, (-64627913242263 : ℚ) / 1152921504606846976⟩, ⟨(16404342118931 : ℚ) / 288230376151711744, (77766743858953 : ℚ) / 1152921504606846976⟩], ![⟨(475174523863613 : ℚ) / 1152921504606846976, (70462553886383 : ℚ) / 144115188075855872⟩, ⟨(-468618567692759 : ℚ) / 576460752303423488, (-221575642563339 : ℚ) / 288230376151711744⟩, ⟨(-64966446603589 : ℚ) / 576460752303423488, (-30484716789673 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step47_accepted : step47.check = true := by
  apply step47.check_of_parts ABCFlow.Leg4Trace.Q2.step47_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
