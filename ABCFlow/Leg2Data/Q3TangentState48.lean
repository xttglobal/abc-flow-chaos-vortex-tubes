/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State48
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box48 : Fin 2 → JetChecker.Box := ![![⟨(-32083591 : ℚ) / 144115188075855872, (128334363 : ℚ) / 576460752303423488⟩, ⟨(-26883713 : ℚ) / 576460752303423488, (13441857 : ℚ) / 288230376151711744⟩, ⟨(-44968853 : ℚ) / 1152921504606846976, (22484425 : ℚ) / 576460752303423488⟩], ![⟨(-25490988055 : ℚ) / 1152921504606846976, (25490987755 : ℚ) / 1152921504606846976⟩, ⟨(-1711807377 : ℚ) / 1152921504606846976, (213975921 : ℚ) / 144115188075855872⟩, ⟨(-469644903 : ℚ) / 576460752303423488, (469644903 : ℚ) / 576460752303423488⟩]]

def state48 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state48, box48⟩

end ABCFlow.Leg2Tangent.Q3
