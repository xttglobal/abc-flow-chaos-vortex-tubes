/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-2439509308715 : ℚ) / 1152921504606846976, (2439509309495 : ℚ) / 1152921504606846976⟩, ⟨(-765257602897 : ℚ) / 1152921504606846976, (765257602925 : ℚ) / 1152921504606846976⟩, ⟨(-2000712751 : ℚ) / 9007199254740992, (256091232141 : ℚ) / 1152921504606846976⟩], ![⟨(-18320458436095 : ℚ) / 1152921504606846976, (9160229218493 : ℚ) / 576460752303423488⟩, ⟨(-5631505631139 : ℚ) / 1152921504606846976, (2815752815571 : ℚ) / 576460752303423488⟩, ⟨(-927248487807 : ℚ) / 576460752303423488, (463624243905 : ℚ) / 288230376151711744⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state122, box122⟩

end ABCFlow.Leg3Tangent.Q1
