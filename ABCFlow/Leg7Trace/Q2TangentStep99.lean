/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState100
import ABCFlow.Leg7Data.Q2TangentState99
import ABCFlow.Leg7Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-286231358692773 : ℚ) / 1152921504606846976, (-17186870499853 : ℚ) / 72057594037927936⟩, ⟨(-1356497688058349 : ℚ) / 1152921504606846976, (-646092757683577 : ℚ) / 576460752303423488⟩, ⟨(-1418039492865501 : ℚ) / 1152921504606846976, (-170092039330541 : ℚ) / 144115188075855872⟩], ![⟨(-29770994485715 : ℚ) / 36028797018963968, (-888264894401453 : ℚ) / 1152921504606846976⟩, ⟨(-2419071962678715 : ℚ) / 576460752303423488, (-286285409534311 : ℚ) / 72057594037927936⟩, ⟨(-1227542982537597 : ℚ) / 288230376151711744, (-4681757114280893 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg7Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
