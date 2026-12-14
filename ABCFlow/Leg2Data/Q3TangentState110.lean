/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State110
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box110 : Fin 2 → JetChecker.Box := ![![⟨(-299970612055 : ℚ) / 1152921504606846976, (149985306031 : ℚ) / 576460752303423488⟩, ⟨(-76281156071 : ℚ) / 288230376151711744, (305124624283 : ℚ) / 1152921504606846976⟩, ⟨(-137665549593 : ℚ) / 576460752303423488, (137665549599 : ℚ) / 576460752303423488⟩], ![⟨(-1209688372859 : ℚ) / 576460752303423488, (1209688372425 : ℚ) / 576460752303423488⟩, ⟨(-2179553066307 : ℚ) / 1152921504606846976, (136222066645 : ℚ) / 72057594037927936⟩, ⟨(-940189009133 : ℚ) / 576460752303423488, (470094504561 : ℚ) / 288230376151711744⟩]]

def state110 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state110, box110⟩

end ABCFlow.Leg2Tangent.Q3
