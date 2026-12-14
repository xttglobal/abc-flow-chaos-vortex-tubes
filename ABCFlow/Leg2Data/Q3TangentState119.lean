/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State119
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box119 : Fin 2 → JetChecker.Box := ![![⟨(-1709810904829 : ℚ) / 1152921504606846976, (1709810904793 : ℚ) / 1152921504606846976⟩, ⟨(-455374610641 : ℚ) / 576460752303423488, (910749221307 : ℚ) / 1152921504606846976⟩, ⟨(-329211389891 : ℚ) / 1152921504606846976, (20575711869 : ℚ) / 72057594037927936⟩], ![⟨(-6062407486925 : ℚ) / 576460752303423488, (757800935825 : ℚ) / 72057594037927936⟩, ⟨(-3155488729165 : ℚ) / 576460752303423488, (3155488729149 : ℚ) / 576460752303423488⟩, ⟨(-2243846736419 : ℚ) / 1152921504606846976, (1121923368197 : ℚ) / 576460752303423488⟩]]

def state119 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state119, box119⟩

end ABCFlow.Leg2Tangent.Q3
