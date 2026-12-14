/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState64
import ABCFlow.Leg3Data.Q0TangentState63
import ABCFlow.Leg3Trace.Q0Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(288821798523201 : ℚ) / 576460752303423488, (302026677223385 : ℚ) / 576460752303423488⟩, ⟨(-567578461332343 : ℚ) / 1152921504606846976, (-136934788525179 : ℚ) / 288230376151711744⟩, ⟨(53572361492911 : ℚ) / 144115188075855872, (228671996975679 : ℚ) / 576460752303423488⟩], ![⟨(1763617544387515 : ℚ) / 576460752303423488, (929678677850923 : ℚ) / 288230376151711744⟩, ⟨(-60981381298959 : ℚ) / 18014398509481984, (-1871628562293505 : ℚ) / 576460752303423488⟩, ⟨(1460686435706621 : ℚ) / 576460752303423488, (768472624123127 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg3Trace.Q0.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
