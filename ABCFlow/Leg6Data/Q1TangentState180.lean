/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State180
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box180 : Fin 2 → JetChecker.Box := ![![⟨(-3510131844933 : ℚ) / 576460752303423488, (7020263691925 : ℚ) / 1152921504606846976⟩, ⟨(-2632129494819 : ℚ) / 1152921504606846976, (1316064747421 : ℚ) / 576460752303423488⟩, ⟨(-142956369139 : ℚ) / 72057594037927936, (1143650953127 : ℚ) / 576460752303423488⟩], ![⟨(-39729690052973 : ℚ) / 1152921504606846976, (39729690050879 : ℚ) / 1152921504606846976⟩, ⟨(-6591118954793 : ℚ) / 576460752303423488, (13182237909583 : ℚ) / 1152921504606846976⟩, ⟨(-1404661292075 : ℚ) / 144115188075855872, (11237290336569 : ℚ) / 1152921504606846976⟩]]

def state180 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state180, box180⟩

end ABCFlow.Leg6Tangent.Q1
