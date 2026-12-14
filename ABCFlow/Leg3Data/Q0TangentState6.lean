/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State6
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box6 : Fin 2 → JetChecker.Box := ![![⟨(-42953 : ℚ) / 1152921504606846976, (21477 : ℚ) / 576460752303423488⟩, ⟨(-33703 : ℚ) / 1152921504606846976, (33703 : ℚ) / 1152921504606846976⟩, ⟨(-9075 : ℚ) / 288230376151711744, (18151 : ℚ) / 576460752303423488⟩], ![⟨(-5678153 : ℚ) / 576460752303423488, (709769 : ℚ) / 72057594037927936⟩, ⟨(-8961555 : ℚ) / 1152921504606846976, (4480777 : ℚ) / 576460752303423488⟩, ⟨(-2416005 : ℚ) / 288230376151711744, (9664023 : ℚ) / 1152921504606846976⟩]]

def state6 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state6, box6⟩

end ABCFlow.Leg3Tangent.Q0
