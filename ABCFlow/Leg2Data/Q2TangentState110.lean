/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-298357434107 : ℚ) / 1152921504606846976, (149178717605 : ℚ) / 576460752303423488⟩, ⟨(-303860088765 : ℚ) / 1152921504606846976, (303860088753 : ℚ) / 1152921504606846976⟩, ⟨(-274063754165 : ℚ) / 1152921504606846976, (274063754179 : ℚ) / 1152921504606846976⟩], ![⟨(-150196114223 : ℚ) / 72057594037927936, (2403137827507 : ℚ) / 1152921504606846976⟩, ⟨(-1083479054911 : ℚ) / 576460752303423488, (270869763729 : ℚ) / 144115188075855872⟩, ⟨(-934289970547 : ℚ) / 576460752303423488, (934289970549 : ℚ) / 576460752303423488⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state110, box110⟩

end ABCFlow.Leg2Tangent.Q2
