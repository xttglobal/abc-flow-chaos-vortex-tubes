/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState99
import ABCFlow.Leg2Data.Q0TangentState98
import ABCFlow.Leg2Trace.Q0Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-234422660242923 : ℚ) / 1152921504606846976, (-112328657790787 : ℚ) / 576460752303423488⟩, ⟨(-1104642226883059 : ℚ) / 1152921504606846976, (-1050441881322107 : ℚ) / 1152921504606846976⟩, ⟨(-578133477695245 : ℚ) / 576460752303423488, (-276925995091401 : ℚ) / 288230376151711744⟩], ![⟨(-839031476605639 : ℚ) / 1152921504606846976, (-781639949183043 : ℚ) / 1152921504606846976⟩, ⟨(-2125062848396781 : ℚ) / 576460752303423488, (-251298053677681 : ℚ) / 72057594037927936⟩, ⟨(-4321289782057723 : ℚ) / 1152921504606846976, (-257358259455761 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg2Trace.Q0.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
