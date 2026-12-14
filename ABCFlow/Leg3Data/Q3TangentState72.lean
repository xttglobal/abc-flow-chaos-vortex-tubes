/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State72
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-17012691387 : ℚ) / 1152921504606846976, (8506345883 : ℚ) / 576460752303423488⟩, ⟨(-25825952939 : ℚ) / 1152921504606846976, (1614122059 : ℚ) / 72057594037927936⟩, ⟨(-19955866973 : ℚ) / 1152921504606846976, (2494483371 : ℚ) / 144115188075855872⟩], ![⟨(-102756648973 : ℚ) / 576460752303423488, (25689162129 : ℚ) / 144115188075855872⟩, ⟨(-116874419015 : ℚ) / 576460752303423488, (116874419005 : ℚ) / 576460752303423488⟩, ⟨(-179417120659 : ℚ) / 1152921504606846976, (179417120651 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state72, box72⟩

end ABCFlow.Leg3Tangent.Q3
