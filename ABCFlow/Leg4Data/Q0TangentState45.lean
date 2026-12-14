/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State45
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box45 : Fin 2 → JetChecker.Box := ![![⟨(-57231679 : ℚ) / 576460752303423488, (57231583 : ℚ) / 576460752303423488⟩, ⟨(-11523525 : ℚ) / 576460752303423488, (2880879 : ℚ) / 144115188075855872⟩, ⟨(-4387627 : ℚ) / 288230376151711744, (17550507 : ℚ) / 1152921504606846976⟩], ![⟨(-15216827815 : ℚ) / 1152921504606846976, (7608413863 : ℚ) / 576460752303423488⟩, ⟨(-1328145209 : ℚ) / 1152921504606846976, (1328145203 : ℚ) / 1152921504606846976⟩, ⟨(-596831457 : ℚ) / 1152921504606846976, (596831457 : ℚ) / 1152921504606846976⟩]]

def state45 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state45, box45⟩

end ABCFlow.Leg4Tangent.Q0
