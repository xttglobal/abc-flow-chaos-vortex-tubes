/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState26
import ABCFlow.Leg6Data.Q3TangentState25
import ABCFlow.Leg6Trace.Q3Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(-1279470099537 : ℚ) / 144115188075855872, (-7757911577755 : ℚ) / 1152921504606846976⟩, ⟨(-18560362141171 : ℚ) / 576460752303423488, (-17445119697537 : ℚ) / 576460752303423488⟩, ⟨(-1874423033411 : ℚ) / 144115188075855872, (-6393688404089 : ℚ) / 576460752303423488⟩], ![⟨(-151352465323253 : ℚ) / 576460752303423488, (-284542931820849 : ℚ) / 1152921504606846976⟩, ⟨(800086972352375 : ℚ) / 1152921504606846976, (447870780587857 : ℚ) / 576460752303423488⟩, ⟨(1006277396015905 : ℚ) / 1152921504606846976, (277643632450011 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg6Trace.Q3.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
