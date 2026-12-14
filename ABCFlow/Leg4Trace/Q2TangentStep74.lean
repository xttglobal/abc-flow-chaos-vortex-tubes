/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState75
import ABCFlow.Leg4Data.Q2TangentState74
import ABCFlow.Leg4Trace.Q2Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(217949971901 : ℚ) / 1125899906842624, (254573194879713 : ℚ) / 1152921504606846976⟩, ⟨(-128687461717357 : ℚ) / 576460752303423488, (-230008637384869 : ℚ) / 1152921504606846976⟩, ⟨(-2689581469203 : ℚ) / 288230376151711744, (33236145073063 : ℚ) / 1152921504606846976⟩], ![⟨(982247721761251 : ℚ) / 1152921504606846976, (146482438611349 : ℚ) / 144115188075855872⟩, ⟨(-1422100040684107 : ℚ) / 1152921504606846976, (-617914306844727 : ℚ) / 576460752303423488⟩, ⟨(366711958003561 : ℚ) / 1152921504606846976, (588022830492693 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg4Trace.Q2.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
