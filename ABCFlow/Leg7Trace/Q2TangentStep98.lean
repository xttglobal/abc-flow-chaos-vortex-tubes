/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState99
import ABCFlow.Leg7Data.Q2TangentState98
import ABCFlow.Leg7Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-72888160019147 : ℚ) / 288230376151711744, (-276816629400069 : ℚ) / 1152921504606846976⟩, ⟨(-171972501161357 : ℚ) / 144115188075855872, (-1348174914809815 : ℚ) / 1152921504606846976⟩, ⟨(-179454631848937 : ℚ) / 144115188075855872, (-1404094685230527 : ℚ) / 1152921504606846976⟩], ![⟨(-970645147830011 : ℚ) / 1152921504606846976, (-464986917947593 : ℚ) / 576460752303423488⟩, ⟨(-4907353261715683 : ℚ) / 1152921504606846976, (-2388885220346167 : ℚ) / 576460752303423488⟩, ⟨(-1242996008076443 : ℚ) / 288230376151711744, (-4824022134144577 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg7Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
