/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-40251 : ℚ) / 1152921504606846976, (40253 : ℚ) / 1152921504606846976⟩, ⟨(-7897 : ℚ) / 288230376151711744, (31587 : ℚ) / 1152921504606846976⟩, ⟨(-8509 : ℚ) / 288230376151711744, (17017 : ℚ) / 576460752303423488⟩], ![⟨(-11307641 : ℚ) / 1152921504606846976, (5653821 : ℚ) / 576460752303423488⟩, ⟨(-4462071 : ℚ) / 576460752303423488, (4462071 : ℚ) / 576460752303423488⟩, ⟨(-601661 : ℚ) / 72057594037927936, (4813289 : ℚ) / 576460752303423488⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state6, box6⟩

end ABCFlow.Leg4Tangent.Q0
