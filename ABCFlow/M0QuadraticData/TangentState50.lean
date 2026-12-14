/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State50
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-1425565563 : ℚ) / 288230376151711744, (5702261913 : ℚ) / 1152921504606846976⟩, ⟨(-576181479 : ℚ) / 576460752303423488, (576181473 : ℚ) / 576460752303423488⟩, ⟨(-1037143661 : ℚ) / 1152921504606846976, (1037143661 : ℚ) / 1152921504606846976⟩], ![⟨(-141008651917 : ℚ) / 288230376151711744, (564034607119 : ℚ) / 1152921504606846976⟩, ⟨(-8018324733 : ℚ) / 288230376151711744, (32073298927 : ℚ) / 1152921504606846976⟩, ⟨(-10507715731 : ℚ) / 576460752303423488, (21015431461 : ℚ) / 1152921504606846976⟩]]

def state50 : QuadraticTangentState := ⟨M0QuadraticTrace.state50, box50⟩

end ABCFlow.M0QuadraticTangentTrace
