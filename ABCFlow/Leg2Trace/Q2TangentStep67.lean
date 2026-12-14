/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState68
import ABCFlow.Leg2Data.Q2TangentState67
import ABCFlow.Leg2Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(420612481121097 : ℚ) / 1152921504606846976, (118547211889377 : ℚ) / 288230376151711744⟩, ⟨(-114147576822447 : ℚ) / 288230376151711744, (-101625958286035 : ℚ) / 288230376151711744⟩, ⟨(61631940294829 : ℚ) / 288230376151711744, (152388923597243 : ℚ) / 576460752303423488⟩], ![⟨(2337300431956843 : ℚ) / 1152921504606846976, (2685014691614251 : ℚ) / 1152921504606846976⟩, ⟨(-1472830642750125 : ℚ) / 576460752303423488, (-2603771836367469 : ℚ) / 1152921504606846976⟩, ⟨(1805929183193913 : ℚ) / 1152921504606846976, (1069607871651305 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg2Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
