/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State51
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box51 : Fin 2 → JetChecker.Box := ![![⟨(-523694331 : ℚ) / 1152921504606846976, (523694307 : ℚ) / 1152921504606846976⟩, ⟨(-60427279 : ℚ) / 1152921504606846976, (60427279 : ℚ) / 1152921504606846976⟩, ⟨(-17000483 : ℚ) / 144115188075855872, (136003853 : ℚ) / 1152921504606846976⟩], ![⟨(-7928751847 : ℚ) / 576460752303423488, (3964375917 : ℚ) / 288230376151711744⟩, ⟨(-1837530789 : ℚ) / 1152921504606846976, (1837530783 : ℚ) / 1152921504606846976⟩, ⟨(-2107030801 : ℚ) / 576460752303423488, (1053515397 : ℚ) / 288230376151711744⟩]]

def state51 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state51, box51⟩

end ABCFlow.Leg6Tangent.Q0
