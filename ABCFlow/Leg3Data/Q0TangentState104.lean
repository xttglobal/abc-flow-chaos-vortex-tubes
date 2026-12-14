/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State104
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box104 : Fin 2 → JetChecker.Box := ![![⟨(-395525066791 : ℚ) / 1152921504606846976, (24720316635 : ℚ) / 72057594037927936⟩, ⟨(-91248142559 : ℚ) / 576460752303423488, (45624071273 : ℚ) / 288230376151711744⟩, ⟨(-80773622483 : ℚ) / 1152921504606846976, (80773622493 : ℚ) / 1152921504606846976⟩], ![⟨(-447646070539 : ℚ) / 144115188075855872, (1790584283299 : ℚ) / 576460752303423488⟩, ⟨(-88729489341 : ℚ) / 72057594037927936, (1419671829463 : ℚ) / 1152921504606846976⟩, ⟨(-148115986215 : ℚ) / 288230376151711744, (74057993107 : ℚ) / 144115188075855872⟩]]

def state104 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state104, box104⟩

end ABCFlow.Leg3Tangent.Q0
