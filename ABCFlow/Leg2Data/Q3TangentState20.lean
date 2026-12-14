/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State20
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box20 : Fin 2 → JetChecker.Box := ![![⟨(-323063 : ℚ) / 576460752303423488, (323061 : ℚ) / 576460752303423488⟩, ⟨(-261965 : ℚ) / 576460752303423488, (130983 : ℚ) / 288230376151711744⟩, ⟨(-57225 : ℚ) / 576460752303423488, (57225 : ℚ) / 576460752303423488⟩], ![⟨(-160450645 : ℚ) / 1152921504606846976, (160450641 : ℚ) / 1152921504606846976⟩, ⟨(-65099879 : ℚ) / 576460752303423488, (65099877 : ℚ) / 576460752303423488⟩, ⟨(-27288287 : ℚ) / 1152921504606846976, (852759 : ℚ) / 36028797018963968⟩]]

def state20 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state20, box20⟩

end ABCFlow.Leg2Tangent.Q3
