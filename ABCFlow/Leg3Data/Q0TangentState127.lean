/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-2262570284363 : ℚ) / 576460752303423488, (1131285142015 : ℚ) / 288230376151711744⟩, ⟨(-585558975993 : ℚ) / 1152921504606846976, (146389744003 : ℚ) / 288230376151711744⟩, ⟨(-79562668895 : ℚ) / 576460752303423488, (39781334451 : ℚ) / 288230376151711744⟩], ![⟨(-33875465951807 : ℚ) / 1152921504606846976, (33875465953939 : ℚ) / 1152921504606846976⟩, ⟨(-2147023837581 : ℚ) / 576460752303423488, (1073511918787 : ℚ) / 288230376151711744⟩, ⟨(-1147683344931 : ℚ) / 1152921504606846976, (1147683344923 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state127, box127⟩

end ABCFlow.Leg3Tangent.Q0
