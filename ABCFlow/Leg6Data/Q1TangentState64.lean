/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-718515067 : ℚ) / 288230376151711744, (2874060231 : ℚ) / 1152921504606846976⟩, ⟨(-191685327 : ℚ) / 1152921504606846976, (191685323 : ℚ) / 1152921504606846976⟩, ⟨(-171859933 : ℚ) / 1152921504606846976, (21482491 : ℚ) / 144115188075855872⟩], ![⟨(-42316669213 : ℚ) / 576460752303423488, (84633338249 : ℚ) / 1152921504606846976⟩, ⟨(-240318455 : ℚ) / 72057594037927936, (480636911 : ℚ) / 144115188075855872⟩, ⟨(-3465810329 : ℚ) / 1152921504606846976, (3465810331 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state64, box64⟩

end ABCFlow.Leg6Tangent.Q1
