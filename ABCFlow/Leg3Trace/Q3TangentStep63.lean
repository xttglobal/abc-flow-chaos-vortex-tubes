/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState64
import ABCFlow.Leg3Data.Q3TangentState63
import ABCFlow.Leg3Trace.Q3Step63

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step63 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step63
  inputBox := box63
  outputBox := box64
  tubeBox := ![![⟨(580060331473659 : ℚ) / 1152921504606846976, (75767374568125 : ℚ) / 144115188075855872⟩, ⟨(-284699840243993 : ℚ) / 576460752303423488, (-137481902725531 : ℚ) / 288230376151711744⟩, ⟨(430662933781601 : ℚ) / 1152921504606846976, (459122683844473 : ℚ) / 1152921504606846976⟩], ![⟨(892595853756389 : ℚ) / 288230376151711744, (1880517228932877 : ℚ) / 576460752303423488⟩, ⟨(-985697492149871 : ℚ) / 288230376151711744, (-1892328457839423 : ℚ) / 576460752303423488⟩, ⟨(2954645289971533 : ℚ) / 1152921504606846976, (776603149882191 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step63_accepted : step63.check = true := by
  apply step63.check_of_parts ABCFlow.Leg3Trace.Q3.step63_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
