/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState121
import ABCFlow.Leg4Data.Q2TangentState120
import ABCFlow.Leg4Trace.Q2Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(180945771662271 : ℚ) / 1152921504606846976, (108069832535295 : ℚ) / 576460752303423488⟩, ⟨(-5155349734293 : ℚ) / 1152921504606846976, (41706201429367 : ℚ) / 1152921504606846976⟩, ⟨(-41299623326929 : ℚ) / 144115188075855872, (-152641584866543 : ℚ) / 576460752303423488⟩], ![⟨(376815462021087 : ℚ) / 576460752303423488, (908574763364599 : ℚ) / 1152921504606846976⟩, ⟨(76387541242243 : ℚ) / 1152921504606846976, (68051491912481 : ℚ) / 288230376151711744⟩, ⟨(-1297767517890797 : ℚ) / 1152921504606846976, (-1163452923529783 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg4Trace.Q2.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
