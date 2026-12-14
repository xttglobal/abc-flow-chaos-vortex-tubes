/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State93
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box93 : Fin 2 → JetChecker.Box := ![![⟨(-130177782695 : ℚ) / 288230376151711744, (4068055675 : ℚ) / 9007199254740992⟩, ⟨(-41393081999 : ℚ) / 576460752303423488, (82786164003 : ℚ) / 1152921504606846976⟩, ⟨(-49466716157 : ℚ) / 1152921504606846976, (24733358077 : ℚ) / 576460752303423488⟩], ![⟨(-1113986043801 : ℚ) / 288230376151711744, (2227972089007 : ℚ) / 576460752303423488⟩, ⟨(-336849708163 : ℚ) / 576460752303423488, (168424854083 : ℚ) / 288230376151711744⟩, ⟨(-400628295777 : ℚ) / 1152921504606846976, (100157073943 : ℚ) / 288230376151711744⟩]]

def state93 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state93, box93⟩

end ABCFlow.Leg4Tangent.Q3
