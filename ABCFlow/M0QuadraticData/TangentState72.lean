/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State72
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box72 : Fin 2 → JetChecker.Box := ![![⟨(-109436076967 : ℚ) / 1152921504606846976, (109436075937 : ℚ) / 1152921504606846976⟩, ⟨(-113828969429 : ℚ) / 1152921504606846976, (113828969425 : ℚ) / 1152921504606846976⟩, ⟨(-104092229061 : ℚ) / 1152921504606846976, (26023057267 : ℚ) / 288230376151711744⟩], ![⟨(-2541945284173 : ℚ) / 1152921504606846976, (635486320625 : ℚ) / 288230376151711744⟩, ⟨(-483258898347 : ℚ) / 576460752303423488, (241629449173 : ℚ) / 288230376151711744⟩, ⟨(-436790871027 : ℚ) / 576460752303423488, (873581742047 : ℚ) / 1152921504606846976⟩]]

def state72 : QuadraticTangentState := ⟨M0QuadraticTrace.state72, box72⟩

end ABCFlow.M0QuadraticTangentTrace
