/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State29
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box29 : Fin 2 → JetChecker.Box := ![![⟨(-1547025 : ℚ) / 576460752303423488, (3094051 : ℚ) / 1152921504606846976⟩, ⟨(-1097705 : ℚ) / 576460752303423488, (1097703 : ℚ) / 576460752303423488⟩, ⟨(-127547 : ℚ) / 288230376151711744, (510187 : ℚ) / 1152921504606846976⟩], ![⟨(-781497407 : ℚ) / 1152921504606846976, (195374353 : ℚ) / 288230376151711744⟩, ⟨(-33359017 : ℚ) / 72057594037927936, (533744269 : ℚ) / 1152921504606846976⟩, ⟨(-48516891 : ℚ) / 576460752303423488, (97033781 : ℚ) / 1152921504606846976⟩]]

def state29 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state29, box29⟩

end ABCFlow.Leg4Tangent.Q2
