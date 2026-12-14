/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-741071 : ℚ) / 1152921504606846976, (46317 : ℚ) / 72057594037927936⟩, ⟨(-1001367 : ℚ) / 1152921504606846976, (1001363 : ℚ) / 1152921504606846976⟩, ⟨(-275387 : ℚ) / 1152921504606846976, (275387 : ℚ) / 1152921504606846976⟩], ![⟨(-4002825 : ℚ) / 576460752303423488, (1000707 : ℚ) / 144115188075855872⟩, ⟨(-5338109 : ℚ) / 576460752303423488, (1334527 : ℚ) / 144115188075855872⟩, ⟨(-1615553 : ℚ) / 576460752303423488, (3231107 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state17, box17⟩

end ABCFlow.Leg6Tangent.Q2
