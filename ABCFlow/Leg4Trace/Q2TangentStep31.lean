/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState32
import ABCFlow.Leg4Data.Q2TangentState31
import ABCFlow.Leg4Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(2098279949927 : ℚ) / 288230376151711744, (2409532799473 : ℚ) / 288230376151711744⟩, ⟨(-851813957979 : ℚ) / 288230376151711744, (-678453553759 : ℚ) / 288230376151711744⟩, ⟨(817458023525 : ℚ) / 144115188075855872, (3666278650285 : ℚ) / 576460752303423488⟩], ![⟨(12631635755957 : ℚ) / 1152921504606846976, (21281256649955 : ℚ) / 1152921504606846976⟩, ⟨(-768752036161711 : ℚ) / 1152921504606846976, (-94394935271321 : ℚ) / 144115188075855872⟩, ⟨(-43787511705211 : ℚ) / 72057594037927936, (-693003894082005 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg4Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
