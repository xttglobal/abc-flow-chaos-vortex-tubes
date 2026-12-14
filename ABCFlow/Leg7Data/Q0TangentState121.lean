/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-3241530222353 : ℚ) / 1152921504606846976, (3241530220963 : ℚ) / 1152921504606846976⟩, ⟨(-1437864031407 : ℚ) / 1152921504606846976, (1437864031361 : ℚ) / 1152921504606846976⟩, ⟨(-34619574311 : ℚ) / 72057594037927936, (69239148619 : ℚ) / 144115188075855872⟩], ![⟨(-20718124356867 : ℚ) / 1152921504606846976, (20718124356865 : ℚ) / 1152921504606846976⟩, ⟨(-4501703545253 : ℚ) / 576460752303423488, (4501703545277 : ℚ) / 576460752303423488⟩, ⟨(-3414254258053 : ℚ) / 1152921504606846976, (853563564523 : ℚ) / 288230376151711744⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state121, box121⟩

end ABCFlow.Leg7Tangent.Q0
