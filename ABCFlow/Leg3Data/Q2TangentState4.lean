/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State4
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box4 : Fin 2 → JetChecker.Box := ![![⟨(-28537 : ℚ) / 1152921504606846976, (14269 : ℚ) / 576460752303423488⟩, ⟨(-371 : ℚ) / 18014398509481984, (11871 : ℚ) / 576460752303423488⟩, ⟨(-22865 : ℚ) / 1152921504606846976, (22863 : ℚ) / 1152921504606846976⟩], ![⟨(-7419773 : ℚ) / 1152921504606846976, (1854943 : ℚ) / 288230376151711744⟩, ⟨(-6202137 : ℚ) / 1152921504606846976, (775267 : ℚ) / 144115188075855872⟩, ⟨(-747051 : ℚ) / 144115188075855872, (747051 : ℚ) / 144115188075855872⟩]]

def state4 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state4, box4⟩

end ABCFlow.Leg3Tangent.Q2
