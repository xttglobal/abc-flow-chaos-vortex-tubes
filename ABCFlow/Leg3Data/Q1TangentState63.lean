/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State63
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box63 : Fin 2 → JetChecker.Box := ![![⟨(-479555701 : ℚ) / 72057594037927936, (7672892743 : ℚ) / 1152921504606846976⟩, ⟨(-5391201927 : ℚ) / 1152921504606846976, (2695600963 : ℚ) / 576460752303423488⟩, ⟨(-5703719125 : ℚ) / 1152921504606846976, (2851859563 : ℚ) / 576460752303423488⟩], ![⟨(-199112040487 : ℚ) / 1152921504606846976, (99556021027 : ℚ) / 576460752303423488⟩, ⟨(-52842300103 : ℚ) / 1152921504606846976, (26421150053 : ℚ) / 576460752303423488⟩, ⟨(-27667494003 : ℚ) / 576460752303423488, (13833747001 : ℚ) / 288230376151711744⟩]]

def state63 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state63, box63⟩

end ABCFlow.Leg3Tangent.Q1
