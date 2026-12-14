/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1State112
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def box112 : Fin 2 → JetChecker.Box := ![![⟨(-341690988373 : ℚ) / 1152921504606846976, (21355686737 : ℚ) / 72057594037927936⟩, ⟨(-425466684121 : ℚ) / 1152921504606846976, (212733342059 : ℚ) / 576460752303423488⟩, ⟨(-43324144235 : ℚ) / 144115188075855872, (86648288475 : ℚ) / 288230376151711744⟩], ![⟨(-330835418639 : ℚ) / 144115188075855872, (2646683348711 : ℚ) / 1152921504606846976⟩, ⟨(-1493748606511 : ℚ) / 576460752303423488, (1493748606505 : ℚ) / 576460752303423488⟩, ⟨(-2357826670087 : ℚ) / 1152921504606846976, (1178913335045 : ℚ) / 576460752303423488⟩]]

def state112 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q1.state112, box112⟩

end ABCFlow.Leg2Tangent.Q1
