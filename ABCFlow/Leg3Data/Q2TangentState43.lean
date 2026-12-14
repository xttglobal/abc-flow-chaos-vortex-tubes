/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State43
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box43 : Fin 2 → JetChecker.Box := ![![⟨(-39811083 : ℚ) / 576460752303423488, (39810987 : ℚ) / 576460752303423488⟩, ⟨(-17804779 : ℚ) / 1152921504606846976, (17804759 : ℚ) / 1152921504606846976⟩, ⟨(-1499421 : ℚ) / 144115188075855872, (11995369 : ℚ) / 1152921504606846976⟩], ![⟨(-5449445185 : ℚ) / 576460752303423488, (5449445197 : ℚ) / 576460752303423488⟩, ⟨(-1270164509 : ℚ) / 1152921504606846976, (158770563 : ℚ) / 144115188075855872⟩, ⟨(-499411051 : ℚ) / 1152921504606846976, (124852763 : ℚ) / 288230376151711744⟩]]

def state43 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state43, box43⟩

end ABCFlow.Leg3Tangent.Q2
