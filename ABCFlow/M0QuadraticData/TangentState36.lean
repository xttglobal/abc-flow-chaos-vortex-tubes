/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State36
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box36 : Fin 2 → JetChecker.Box := ![![⟨(-261557589 : ℚ) / 1152921504606846976, (261557553 : ℚ) / 1152921504606846976⟩, ⟨(-12579459 : ℚ) / 144115188075855872, (100635657 : ℚ) / 1152921504606846976⟩, ⟨(-20350847 : ℚ) / 576460752303423488, (40701693 : ℚ) / 1152921504606846976⟩], ![⟨(-6116177557 : ℚ) / 144115188075855872, (12232355099 : ℚ) / 288230376151711744⟩, ⟨(-15302428639 : ℚ) / 1152921504606846976, (7651214315 : ℚ) / 576460752303423488⟩, ⟨(-3987335747 : ℚ) / 1152921504606846976, (1993667873 : ℚ) / 576460752303423488⟩]]

def state36 : QuadraticTangentState := ⟨M0QuadraticTrace.state36, box36⟩

end ABCFlow.M0QuadraticTangentTrace
