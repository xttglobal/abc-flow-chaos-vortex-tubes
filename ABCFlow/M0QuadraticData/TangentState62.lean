/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State62
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-19520377535 : ℚ) / 288230376151711744, (19520377175 : ℚ) / 288230376151711744⟩, ⟨(-17516721709 : ℚ) / 576460752303423488, (35033443413 : ℚ) / 1152921504606846976⟩, ⟨(-1303305113 : ℚ) / 36028797018963968, (1303305113 : ℚ) / 36028797018963968⟩], ![⟨(-3029192748647 : ℚ) / 1152921504606846976, (3029192746309 : ℚ) / 1152921504606846976⟩, ⟨(-197633550253 : ℚ) / 576460752303423488, (395267100503 : ℚ) / 1152921504606846976⟩, ⟨(-28786809279 : ℚ) / 72057594037927936, (460588948461 : ℚ) / 1152921504606846976⟩]]

def state62 : QuadraticTangentState := ⟨M0QuadraticTrace.state62, box62⟩

end ABCFlow.M0QuadraticTangentTrace
