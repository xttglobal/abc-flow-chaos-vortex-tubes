/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState62
import ABCFlow.Leg2Data.Q2TangentState61
import ABCFlow.Leg2Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(156729309149313 : ℚ) / 288230376151711744, (81939565619821 : ℚ) / 144115188075855872⟩, ⟨(-609857140067393 : ℚ) / 1152921504606846976, (-287878366469497 : ℚ) / 576460752303423488⟩, ⟨(240638670438227 : ℚ) / 576460752303423488, (125521634278249 : ℚ) / 288230376151711744⟩], ![⟨(922445419052747 : ℚ) / 288230376151711744, (1931481599016771 : ℚ) / 576460752303423488⟩, ⟨(-4014157885212199 : ℚ) / 1152921504606846976, (-3812605340530793 : ℚ) / 1152921504606846976⟩, ⟨(2994976410371515 : ℚ) / 1152921504606846976, (793544093337005 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg2Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
