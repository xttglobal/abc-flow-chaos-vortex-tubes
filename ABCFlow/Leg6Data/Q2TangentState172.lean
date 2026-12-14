/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State172
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box172 : Fin 2 → JetChecker.Box := ![![⟨(-827397881725 : ℚ) / 576460752303423488, (827397883467 : ℚ) / 576460752303423488⟩, ⟨(-1270171283693 : ℚ) / 1152921504606846976, (1270171283771 : ℚ) / 1152921504606846976⟩, ⟨(-698221953975 : ℚ) / 576460752303423488, (1396443907915 : ℚ) / 1152921504606846976⟩], ![⟨(-14121330540461 : ℚ) / 1152921504606846976, (1765166317821 : ℚ) / 144115188075855872⟩, ⟨(-6689972908949 : ℚ) / 1152921504606846976, (6689972908999 : ℚ) / 1152921504606846976⟩, ⟨(-859853090019 : ℚ) / 144115188075855872, (1719706180037 : ℚ) / 288230376151711744⟩]]

def state172 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state172, box172⟩

end ABCFlow.Leg6Tangent.Q2
