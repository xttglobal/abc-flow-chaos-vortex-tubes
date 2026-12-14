/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State92
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box92 : Fin 2 → JetChecker.Box := ![![⟨(-457900827219 : ℚ) / 1152921504606846976, (228950415473 : ℚ) / 576460752303423488⟩, ⟨(-40119480849 : ℚ) / 576460752303423488, (80238961703 : ℚ) / 1152921504606846976⟩, ⟨(-48437369511 : ℚ) / 1152921504606846976, (48437369511 : ℚ) / 1152921504606846976⟩], ![⟨(-977919518125 : ℚ) / 288230376151711744, (1955839033895 : ℚ) / 576460752303423488⟩, ⟨(-652245026977 : ℚ) / 1152921504606846976, (163061256743 : ℚ) / 288230376151711744⟩, ⟨(-196203677247 : ℚ) / 576460752303423488, (3065682457 : ℚ) / 9007199254740992⟩]]

def state92 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state92, box92⟩

end ABCFlow.Leg4Tangent.Q1
