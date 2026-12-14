/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-37012434271 : ℚ) / 144115188075855872, (296099473771 : ℚ) / 1152921504606846976⟩, ⟨(-16626053075 : ℚ) / 72057594037927936, (66504212297 : ℚ) / 288230376151711744⟩, ⟨(-229281592481 : ℚ) / 1152921504606846976, (229281592487 : ℚ) / 1152921504606846976⟩], ![⟨(-150778222397 : ℚ) / 72057594037927936, (150778222415 : ℚ) / 72057594037927936⟩, ⟨(-118945724739 : ℚ) / 72057594037927936, (1903131595787 : ℚ) / 1152921504606846976⟩, ⟨(-779344645303 : ℚ) / 576460752303423488, (779344645313 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q0.state109, box109⟩

end ABCFlow.Leg2Tangent.Q0
