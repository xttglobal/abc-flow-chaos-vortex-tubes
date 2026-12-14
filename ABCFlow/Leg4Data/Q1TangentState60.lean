/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State60
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box60 : Fin 2 → JetChecker.Box := ![![⟨(-4204773217 : ℚ) / 1152921504606846976, (1051194021 : ℚ) / 288230376151711744⟩, ⟨(-2059515151 : ℚ) / 1152921504606846976, (2059515159 : ℚ) / 1152921504606846976⟩, ⟨(-481226491 : ℚ) / 288230376151711744, (481226491 : ℚ) / 288230376151711744⟩], ![⟨(-172567382283 : ℚ) / 1152921504606846976, (172567378617 : ℚ) / 1152921504606846976⟩, ⟨(-21627727875 : ℚ) / 1152921504606846976, (21627727867 : ℚ) / 1152921504606846976⟩, ⟨(-19807441317 : ℚ) / 1152921504606846976, (9903720659 : ℚ) / 576460752303423488⟩]]

def state60 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state60, box60⟩

end ABCFlow.Leg4Tangent.Q1
