/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState45
import ABCFlow.Leg3Data.Q0TangentState44
import ABCFlow.Leg3Trace.Q0Step44

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step44 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step44
  inputBox := box44
  outputBox := box45
  tubeBox := ![![⟨(15264845805417 : ℚ) / 288230376151711744, (35742928807931 : ℚ) / 576460752303423488⟩, ⟨(-23804186912303 : ℚ) / 576460752303423488, (-39506822821235 : ℚ) / 1152921504606846976⟩, ⟨(42166694488199 : ℚ) / 1152921504606846976, (49700951255485 : ℚ) / 1152921504606846976⟩], ![⟨(43677018765677 : ℚ) / 144115188075855872, (414653330907455 : ℚ) / 1152921504606846976⟩, ⟨(-440041596074141 : ℚ) / 576460752303423488, (-425524425303387 : ℚ) / 576460752303423488⟩, ⟨(-314013610009399 : ℚ) / 1152921504606846976, (-237071525793383 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step44_accepted : step44.check = true := by
  apply step44.check_of_parts ABCFlow.Leg3Trace.Q0.step44_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
