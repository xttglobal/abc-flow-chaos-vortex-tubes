/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State52
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box52 : Fin 2 → JetChecker.Box := ![![⟨(-69432305 : ℚ) / 144115188075855872, (277728925 : ℚ) / 576460752303423488⟩, ⟨(-67579731 : ℚ) / 576460752303423488, (67579725 : ℚ) / 576460752303423488⟩, ⟨(-121131855 : ℚ) / 1152921504606846976, (7570741 : ℚ) / 72057594037927936⟩], ![⟨(-49707307717 : ℚ) / 1152921504606846976, (24853653723 : ℚ) / 576460752303423488⟩, ⟨(-2636866313 : ℚ) / 1152921504606846976, (2636866311 : ℚ) / 1152921504606846976⟩, ⟨(-459460557 : ℚ) / 288230376151711744, (918921113 : ℚ) / 576460752303423488⟩]]

def state52 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state52, box52⟩

end ABCFlow.Leg4Tangent.Q0
