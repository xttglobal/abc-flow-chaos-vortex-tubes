/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState65
import ABCFlow.Leg7Data.Q0TangentState64
import ABCFlow.Leg7Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(745416641894057 : ℚ) / 1152921504606846976, (779527505154137 : ℚ) / 1152921504606846976⟩, ⟨(-732329218153917 : ℚ) / 1152921504606846976, (-353397031464249 : ℚ) / 576460752303423488⟩, ⟨(551768069973655 : ℚ) / 1152921504606846976, (588871663236899 : ℚ) / 1152921504606846976⟩], ![⟨(3923558503422969 : ℚ) / 1152921504606846976, (4137796996646413 : ℚ) / 1152921504606846976⟩, ⟨(-4339789615802107 : ℚ) / 1152921504606846976, (-260126372258777 : ℚ) / 72057594037927936⟩, ⟨(809698102972967 : ℚ) / 288230376151711744, (852275039752487 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg7Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
