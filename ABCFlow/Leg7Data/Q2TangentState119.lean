/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-554761076281 : ℚ) / 288230376151711744, (2219044306521 : ℚ) / 1152921504606846976⟩, ⟨(-169061790557 : ℚ) / 144115188075855872, (676247162225 : ℚ) / 576460752303423488⟩, ⟨(-142323031139 : ℚ) / 288230376151711744, (71161515569 : ℚ) / 144115188075855872⟩], ![⟨(-7162492206327 : ℚ) / 576460752303423488, (14324984414053 : ℚ) / 1152921504606846976⟩, ⟨(-4255692417309 : ℚ) / 576460752303423488, (4255692417335 : ℚ) / 576460752303423488⟩, ⟨(-1761964960825 : ℚ) / 576460752303423488, (3523929921703 : ℚ) / 1152921504606846976⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state119, box119⟩

end ABCFlow.Leg7Tangent.Q2
