/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State129
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box129 : Fin 2 → JetChecker.Box := ![![⟨(-1034598987931 : ℚ) / 144115188075855872, (64662436723 : ℚ) / 9007199254740992⟩, ⟨(-529537512329 : ℚ) / 576460752303423488, (1059075024625 : ℚ) / 1152921504606846976⟩, ⟨(-160347022683 : ℚ) / 576460752303423488, (320694045355 : ℚ) / 1152921504606846976⟩], ![⟨(-26346759541421 : ℚ) / 576460752303423488, (52693519082795 : ℚ) / 1152921504606846976⟩, ⟨(-6611744720553 : ℚ) / 1152921504606846976, (1652936180147 : ℚ) / 288230376151711744⟩, ⟨(-1970852995811 : ℚ) / 1152921504606846976, (1970852995831 : ℚ) / 1152921504606846976⟩]]

def state129 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state129, box129⟩

end ABCFlow.Leg7Tangent.Q0
