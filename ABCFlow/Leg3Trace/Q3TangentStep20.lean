/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState21
import ABCFlow.Leg3Data.Q3TangentState20
import ABCFlow.Leg3Trace.Q3Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(1083934915591 : ℚ) / 576460752303423488, (2459268486303 : ℚ) / 1152921504606846976⟩, ⟨(-148358001653 : ℚ) / 576460752303423488, (-139934144207 : ℚ) / 576460752303423488⟩, ⟨(288104648327 : ℚ) / 144115188075855872, (2530707218501 : ℚ) / 1152921504606846976⟩], ![⟨(-36711421720521 : ℚ) / 576460752303423488, (-61737620952095 : ℚ) / 1152921504606846976⟩, ⟨(-33840678876267 : ℚ) / 72057594037927936, (-2006485773705 : ℚ) / 4503599627370496⟩, ⟨(-506316528419393 : ℚ) / 1152921504606846976, (-479254498089693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg3Trace.Q3.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
