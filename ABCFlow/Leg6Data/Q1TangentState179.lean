/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State179
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box179 : Fin 2 → JetChecker.Box := ![![⟨(-5654593480437 : ℚ) / 1152921504606846976, (2827296741203 : ℚ) / 576460752303423488⟩, ⟨(-1335473255475 : ℚ) / 576460752303423488, (1335473255489 : ℚ) / 576460752303423488⟩, ⟨(-2497286693691 : ℚ) / 1152921504606846976, (2497286693725 : ℚ) / 1152921504606846976⟩], ![⟨(-32725999583797 : ℚ) / 1152921504606846976, (8181499895447 : ℚ) / 288230376151711744⟩, ⟨(-1675055986433 : ℚ) / 144115188075855872, (6700223945729 : ℚ) / 576460752303423488⟩, ⟨(-3067685211745 : ℚ) / 288230376151711744, (12270740846945 : ℚ) / 1152921504606846976⟩]]

def state179 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state179, box179⟩

end ABCFlow.Leg6Tangent.Q1
