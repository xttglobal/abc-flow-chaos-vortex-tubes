/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-2553598105 : ℚ) / 1152921504606846976, (638399519 : ℚ) / 288230376151711744⟩, ⟨(-584726853 : ℚ) / 1152921504606846976, (584726851 : ℚ) / 1152921504606846976⟩, ⟨(-77756219 : ℚ) / 144115188075855872, (38878109 : ℚ) / 72057594037927936⟩], ![⟨(-69665659897 : ℚ) / 1152921504606846976, (69665659761 : ℚ) / 1152921504606846976⟩, ⟨(-2369639249 : ℚ) / 288230376151711744, (2369639251 : ℚ) / 288230376151711744⟩, ⟨(-10116998457 : ℚ) / 1152921504606846976, (158078101 : ℚ) / 18014398509481984⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state71, box71⟩

end ABCFlow.Leg6Tangent.Q1
