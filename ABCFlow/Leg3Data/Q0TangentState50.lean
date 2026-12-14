/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-373567309 : ℚ) / 1152921504606846976, (373567159 : ℚ) / 1152921504606846976⟩, ⟨(-42019425 : ℚ) / 576460752303423488, (84038843 : ℚ) / 1152921504606846976⟩, ⟨(-4557579 : ℚ) / 72057594037927936, (72921265 : ℚ) / 1152921504606846976⟩], ![⟨(-17788307685 : ℚ) / 576460752303423488, (35576615887 : ℚ) / 1152921504606846976⟩, ⟨(-2093201249 : ℚ) / 1152921504606846976, (2093201263 : ℚ) / 1152921504606846976⟩, ⟨(-1299430347 : ℚ) / 1152921504606846976, (1299430349 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state50, box50⟩

end ABCFlow.Leg3Tangent.Q0
