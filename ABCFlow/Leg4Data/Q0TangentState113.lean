/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-192651214555 : ℚ) / 576460752303423488, (385302428095 : ℚ) / 1152921504606846976⟩, ⟨(-444233436759 : ℚ) / 1152921504606846976, (27764589797 : ℚ) / 72057594037927936⟩, ⟨(-382380917515 : ℚ) / 1152921504606846976, (382380917547 : ℚ) / 1152921504606846976⟩], ![⟨(-2946300580907 : ℚ) / 1152921504606846976, (2946300580387 : ℚ) / 1152921504606846976⟩, ⟨(-1510961852317 : ℚ) / 576460752303423488, (377740463083 : ℚ) / 144115188075855872⟩, ⟨(-2506672752107 : ℚ) / 1152921504606846976, (2506672752051 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state113, box113⟩

end ABCFlow.Leg4Tangent.Q0
