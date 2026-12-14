/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State130
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box130 : Fin 2 → JetChecker.Box := ![![⟨(-63920447741 : ℚ) / 144115188075855872, (255681792581 : ℚ) / 576460752303423488⟩, ⟨(-96601545855 : ℚ) / 1152921504606846976, (96601546025 : ℚ) / 1152921504606846976⟩, ⟨(-64398048147 : ℚ) / 1152921504606846976, (64398048149 : ℚ) / 1152921504606846976⟩], ![⟨(-7773499015449 : ℚ) / 1152921504606846976, (971687376531 : ℚ) / 144115188075855872⟩, ⟨(-793214711063 : ℚ) / 1152921504606846976, (793214710953 : ℚ) / 1152921504606846976⟩, ⟨(-406004800665 : ℚ) / 1152921504606846976, (203002400331 : ℚ) / 576460752303423488⟩]]

def state130 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state130, box130⟩

end ABCFlow.Leg6Tangent.Q1
