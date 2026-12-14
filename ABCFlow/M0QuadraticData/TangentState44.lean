/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State44
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box44 : Fin 2 → JetChecker.Box := ![![⟨(-766941729 : ℚ) / 576460752303423488, (1533883327 : ℚ) / 1152921504606846976⟩, ⟨(-314369867 : ℚ) / 1152921504606846976, (314369853 : ℚ) / 1152921504606846976⟩, ⟨(-14388477 : ℚ) / 72057594037927936, (115107815 : ℚ) / 576460752303423488⟩], ![⟨(-203392108649 : ℚ) / 1152921504606846976, (203392108437 : ℚ) / 1152921504606846976⟩, ⟨(-20716157167 : ℚ) / 1152921504606846976, (10358078581 : ℚ) / 576460752303423488⟩, ⟨(-9122719823 : ℚ) / 1152921504606846976, (9122719823 : ℚ) / 1152921504606846976⟩]]

def state44 : QuadraticTangentState := ⟨M0QuadraticTrace.state44, box44⟩

end ABCFlow.M0QuadraticTangentTrace
