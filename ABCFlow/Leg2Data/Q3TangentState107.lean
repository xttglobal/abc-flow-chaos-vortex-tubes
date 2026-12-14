/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State107
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box107 : Fin 2 → JetChecker.Box := ![![⟨(-332854349175 : ℚ) / 1152921504606846976, (332854349187 : ℚ) / 1152921504606846976⟩, ⟨(-119659457383 : ℚ) / 576460752303423488, (119659457381 : ℚ) / 576460752303423488⟩, ⟨(-19810997483 : ℚ) / 144115188075855872, (158487979871 : ℚ) / 1152921504606846976⟩], ![⟨(-694244538715 : ℚ) / 288230376151711744, (694244538413 : ℚ) / 288230376151711744⟩, ⟨(-866901974725 : ℚ) / 576460752303423488, (866901974733 : ℚ) / 576460752303423488⟩, ⟨(-542424409519 : ℚ) / 576460752303423488, (67803051189 : ℚ) / 72057594037927936⟩]]

def state107 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state107, box107⟩

end ABCFlow.Leg2Tangent.Q3
