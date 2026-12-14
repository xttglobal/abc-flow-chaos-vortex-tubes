/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State183
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box183 : Fin 2 → JetChecker.Box := ![![⟨(-11617528375391 : ℚ) / 1152921504606846976, (5808764189129 : ℚ) / 576460752303423488⟩, ⟨(-1438789060127 : ℚ) / 576460752303423488, (2877578120275 : ℚ) / 1152921504606846976⟩, ⟨(-1985333155441 : ℚ) / 1152921504606846976, (124083322217 : ℚ) / 72057594037927936⟩], ![⟨(-63799653796317 : ℚ) / 1152921504606846976, (63799653795819 : ℚ) / 1152921504606846976⟩, ⟨(-14344950682483 : ℚ) / 1152921504606846976, (14344950682481 : ℚ) / 1152921504606846976⟩, ⟨(-1216468879485 : ℚ) / 144115188075855872, (9731751035877 : ℚ) / 1152921504606846976⟩]]

def state183 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state183, box183⟩

end ABCFlow.Leg6Tangent.Q0
