/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State27
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box27 : Fin 2 → JetChecker.Box := ![![⟨(-33076455 : ℚ) / 1152921504606846976, (33076449 : ℚ) / 1152921504606846976⟩, ⟨(-12601319 : ℚ) / 576460752303423488, (6300657 : ℚ) / 288230376151711744⟩, ⟨(-2672065 : ℚ) / 576460752303423488, (5344129 : ℚ) / 1152921504606846976⟩], ![⟨(-1033376249 : ℚ) / 144115188075855872, (8267009973 : ℚ) / 1152921504606846976⟩, ⟨(-6202151457 : ℚ) / 1152921504606846976, (6202151451 : ℚ) / 1152921504606846976⟩, ⟨(-1104801831 : ℚ) / 1152921504606846976, (552400915 : ℚ) / 576460752303423488⟩]]

def state27 : QuadraticTangentState := ⟨M0QuadraticTrace.state27, box27⟩

end ABCFlow.M0QuadraticTangentTrace
