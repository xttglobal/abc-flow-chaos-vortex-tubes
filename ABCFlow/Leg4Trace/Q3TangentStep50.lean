/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState51
import ABCFlow.Leg4Data.Q3TangentState50
import ABCFlow.Leg4Trace.Q3Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(74512266008365 : ℚ) / 576460752303423488, (174848355478231 : ℚ) / 1152921504606846976⟩, ⟨(-133889749830521 : ℚ) / 1152921504606846976, (-111697809649589 : ℚ) / 1152921504606846976⟩, ⟨(109089366668119 : ℚ) / 1152921504606846976, (129346935225097 : ℚ) / 1152921504606846976⟩], ![⟨(785435858618767 : ℚ) / 1152921504606846976, (929332931496083 : ℚ) / 1152921504606846976⟩, ⟨(-148648062307607 : ℚ) / 144115188075855872, (-1083123316574015 : ℚ) / 1152921504606846976⟩, ⟨(52381948244595 : ℚ) / 288230376151711744, (178733205200083 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg4Trace.Q3.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
