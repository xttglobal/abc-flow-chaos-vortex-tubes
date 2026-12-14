/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State37
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box37 : Fin 2 → JetChecker.Box := ![![⟨(-164927175 : ℚ) / 576460752303423488, (82463577 : ℚ) / 288230376151711744⟩, ⟨(-57460833 : ℚ) / 576460752303423488, (114921651 : ℚ) / 1152921504606846976⟩, ⟨(-12630373 : ℚ) / 288230376151711744, (12630373 : ℚ) / 288230376151711744⟩], ![⟨(-29589635247 : ℚ) / 576460752303423488, (59179270423 : ℚ) / 1152921504606846976⟩, ⟨(-2010427659 : ℚ) / 144115188075855872, (1005213829 : ℚ) / 72057594037927936⟩, ⟨(-4459649733 : ℚ) / 1152921504606846976, (4459649731 : ℚ) / 1152921504606846976⟩]]

def state37 : QuadraticTangentState := ⟨M0QuadraticTrace.state37, box37⟩

end ABCFlow.M0QuadraticTangentTrace
