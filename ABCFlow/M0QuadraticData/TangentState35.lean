/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State35
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box35 : Fin 2 → JetChecker.Box := ![![⟨(-103157887 : ℚ) / 576460752303423488, (6447367 : ℚ) / 36028797018963968⟩, ⟨(-87989593 : ℚ) / 1152921504606846976, (43994789 : ℚ) / 576460752303423488⟩, ⟨(-8182011 : ℚ) / 288230376151711744, (32728043 : ℚ) / 1152921504606846976⟩], ![⟨(-40208033307 : ℚ) / 1152921504606846976, (5026004157 : ℚ) / 144115188075855872⟩, ⟨(-7225685289 : ℚ) / 576460752303423488, (14451370569 : ℚ) / 1152921504606846976⟩, ⟨(-1772801707 : ℚ) / 576460752303423488, (3545603413 : ℚ) / 1152921504606846976⟩]]

def state35 : QuadraticTangentState := ⟨M0QuadraticTrace.state35, box35⟩

end ABCFlow.M0QuadraticTangentTrace
