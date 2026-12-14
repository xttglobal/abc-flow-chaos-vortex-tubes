/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State18
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box18 : Fin 2 → JetChecker.Box := ![![⟨(-419031 : ℚ) / 1152921504606846976, (419031 : ℚ) / 1152921504606846976⟩, ⟨(-328391 : ℚ) / 1152921504606846976, (20525 : ℚ) / 72057594037927936⟩, ⟨(-87599 : ℚ) / 1152921504606846976, (43801 : ℚ) / 576460752303423488⟩], ![⟨(-14977887 : ℚ) / 144115188075855872, (14977887 : ℚ) / 144115188075855872⟩, ⟨(-46970211 : ℚ) / 576460752303423488, (93940413 : ℚ) / 1152921504606846976⟩, ⟨(-24596047 : ℚ) / 1152921504606846976, (6149011 : ℚ) / 288230376151711744⟩]]

def state18 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state18, box18⟩

end ABCFlow.Leg4Tangent.Q1
