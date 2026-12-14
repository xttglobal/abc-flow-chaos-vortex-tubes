/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState89
import ABCFlow.Leg6Data.Q3TangentState88
import ABCFlow.Leg6Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-15135465575089 : ℚ) / 1152921504606846976, (-1832434625053 : ℚ) / 144115188075855872⟩, ⟨(-15172916281581 : ℚ) / 288230376151711744, (-60282631984641 : ℚ) / 1152921504606846976⟩, ⟨(-32557925489073 : ℚ) / 576460752303423488, (-61706873854177 : ℚ) / 1152921504606846976⟩], ![⟨(-3802071084567 : ℚ) / 576460752303423488, (5178936520517 : ℚ) / 1152921504606846976⟩, ⟨(-982023872310911 : ℚ) / 1152921504606846976, (-239606003779541 : ℚ) / 288230376151711744⟩, ⟨(-55065793156215 : ℚ) / 72057594037927936, (-844655264603303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg6Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
