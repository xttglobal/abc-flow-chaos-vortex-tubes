/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-770157808191 : ℚ) / 1152921504606846976, (770157801677 : ℚ) / 1152921504606846976⟩, ⟨(-299407635291 : ℚ) / 1152921504606846976, (74851908825 : ℚ) / 288230376151711744⟩, ⟨(-125646623545 : ℚ) / 1152921504606846976, (31411655885 : ℚ) / 288230376151711744⟩], ![⟨(-5933695994021 : ℚ) / 1152921504606846976, (2966847997363 : ℚ) / 576460752303423488⟩, ⟨(-250257211313 : ℚ) / 144115188075855872, (1001028845249 : ℚ) / 576460752303423488⟩, ⟨(-791766459777 : ℚ) / 1152921504606846976, (197941614945 : ℚ) / 288230376151711744⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q1.state104, box104⟩

end ABCFlow.Leg7Tangent.Q1
