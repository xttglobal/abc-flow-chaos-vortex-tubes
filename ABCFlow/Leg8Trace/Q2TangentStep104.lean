/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState105
import ABCFlow.Leg8Data.Q2TangentState104
import ABCFlow.Leg8Trace.Q2Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-133038760676553 : ℚ) / 1152921504606846976, (-100229694577867 : ℚ) / 1152921504606846976⟩, ⟨(-95443906333875 : ℚ) / 144115188075855872, (-661542445807485 : ℚ) / 1152921504606846976⟩, ⟨(-414844188979929 : ℚ) / 576460752303423488, (-723935561124439 : ℚ) / 1152921504606846976⟩], ![⟨(-332053102673 : ℚ) / 1125899906842624, (-110415593476025 : ℚ) / 576460752303423488⟩, ⟨(-326976685076559 : ℚ) / 144115188075855872, (-2256299585454059 : ℚ) / 1152921504606846976⟩, ⟨(-343565011965979 : ℚ) / 144115188075855872, (-595887687551547 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg8Trace.Q2.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
