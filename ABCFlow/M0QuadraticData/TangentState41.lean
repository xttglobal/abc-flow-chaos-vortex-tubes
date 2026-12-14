/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State41
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box41 : Fin 2 → JetChecker.Box := ![![⟨(-803200061 : ℚ) / 1152921504606846976, (401599989 : ℚ) / 576460752303423488⟩, ⟨(-98736795 : ℚ) / 576460752303423488, (197473575 : ℚ) / 1152921504606846976⟩, ⟨(-29759557 : ℚ) / 288230376151711744, (29759557 : ℚ) / 288230376151711744⟩], ![⟨(-121417998861 : ℚ) / 1152921504606846976, (15177249841 : ℚ) / 144115188075855872⟩, ⟨(-9339560665 : ℚ) / 576460752303423488, (18679121323 : ℚ) / 1152921504606846976⟩, ⟨(-1681294595 : ℚ) / 288230376151711744, (1681294595 : ℚ) / 288230376151711744⟩]]

def state41 : QuadraticTangentState := ⟨M0QuadraticTrace.state41, box41⟩

end ABCFlow.M0QuadraticTangentTrace
