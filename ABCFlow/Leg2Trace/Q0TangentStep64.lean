/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState65
import ABCFlow.Leg2Data.Q0TangentState64
import ABCFlow.Leg2Trace.Q0Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(566842413025045 : ℚ) / 1152921504606846976, (609820679667863 : ℚ) / 1152921504606846976⟩, ⟨(-578307859630997 : ℚ) / 1152921504606846976, (-270629430180027 : ℚ) / 576460752303423488⟩, ⟨(405484027720185 : ℚ) / 1152921504606846976, (56323886529811 : ℚ) / 144115188075855872⟩], ![⟨(1627467772394071 : ℚ) / 576460752303423488, (1769305473723687 : ℚ) / 576460752303423488⟩, ⟨(-3756356075509721 : ℚ) / 1152921504606846976, (-874074894921139 : ℚ) / 288230376151711744⟩, ⟨(2678623677115001 : ℚ) / 1152921504606846976, (1462139384453963 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg2Trace.Q0.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
