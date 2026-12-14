/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State178
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box178 : Fin 2 → JetChecker.Box := ![![⟨(-4446505568505 : ℚ) / 1152921504606846976, (4446505571243 : ℚ) / 1152921504606846976⟩, ⟨(-85970462283 : ℚ) / 36028797018963968, (1375527396579 : ℚ) / 576460752303423488⟩, ⟨(-2638641826711 : ℚ) / 1152921504606846976, (2638641826645 : ℚ) / 1152921504606846976⟩], ![⟨(-26653002425237 : ℚ) / 1152921504606846976, (26653002426869 : ℚ) / 1152921504606846976⟩, ⟨(-6930035792571 : ℚ) / 576460752303423488, (3465017896297 : ℚ) / 288230376151711744⟩, ⟨(-1623396928037 : ℚ) / 144115188075855872, (12987175424285 : ℚ) / 1152921504606846976⟩]]

def state178 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state178, box178⟩

end ABCFlow.Leg6Tangent.Q2
