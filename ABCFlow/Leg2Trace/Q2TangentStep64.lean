/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState65
import ABCFlow.Leg2Data.Q2TangentState64
import ABCFlow.Leg2Trace.Q2Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(568667655758469 : ℚ) / 1152921504606846976, (152885621014799 : ℚ) / 288230376151711744⟩, ⟨(-144967015061501 : ℚ) / 288230376151711744, (-135738509229087 : ℚ) / 288230376151711744⟩, ⟨(203535866835989 : ℚ) / 576460752303423488, (452075049795283 : ℚ) / 1152921504606846976⟩], ![⟨(1641416900522247 : ℚ) / 576460752303423488, (1783597202085603 : ℚ) / 576460752303423488⟩, ⟨(-3783788396000267 : ℚ) / 1152921504606846976, (-3523433675300731 : ℚ) / 1152921504606846976⟩, ⟨(2700017176663289 : ℚ) / 1152921504606846976, (2946281797788009 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg2Trace.Q2.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
