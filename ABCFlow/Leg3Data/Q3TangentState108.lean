/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State108
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box108 : Fin 2 → JetChecker.Box := ![![⟨(-289587688117 : ℚ) / 1152921504606846976, (289587688747 : ℚ) / 1152921504606846976⟩, ⟨(-112965991677 : ℚ) / 576460752303423488, (225931983371 : ℚ) / 1152921504606846976⟩, ⟨(-170179798097 : ℚ) / 1152921504606846976, (2659059345 : ℚ) / 18014398509481984⟩], ![⟨(-2563099217869 : ℚ) / 1152921504606846976, (2563099216255 : ℚ) / 1152921504606846976⟩, ⟨(-1741691343557 : ℚ) / 1152921504606846976, (435422835897 : ℚ) / 288230376151711744⟩, ⟨(-620679365385 : ℚ) / 576460752303423488, (620679365371 : ℚ) / 576460752303423488⟩]]

def state108 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state108, box108⟩

end ABCFlow.Leg3Tangent.Q3
