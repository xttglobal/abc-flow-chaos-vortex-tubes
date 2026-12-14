/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-12916457753 : ℚ) / 1152921504606846976, (3229114445 : ℚ) / 288230376151711744⟩, ⟨(-957813425 : ℚ) / 72057594037927936, (7662507467 : ℚ) / 576460752303423488⟩, ⟨(-304489305 : ℚ) / 1152921504606846976, (38061163 : ℚ) / 144115188075855872⟩], ![⟨(-226808042621 : ℚ) / 1152921504606846976, (7087751327 : ℚ) / 36028797018963968⟩, ⟨(-30622070801 : ℚ) / 144115188075855872, (244976566319 : ℚ) / 1152921504606846976⟩, ⟨(-2423354525 : ℚ) / 576460752303423488, (4846709051 : ℚ) / 1152921504606846976⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state96, box96⟩

end ABCFlow.Leg6Tangent.Q1
