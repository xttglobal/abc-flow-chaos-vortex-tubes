/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-990053313 : ℚ) / 1152921504606846976, (990053755 : ℚ) / 1152921504606846976⟩, ⟨(-306980303 : ℚ) / 1152921504606846976, (153490153 : ℚ) / 576460752303423488⟩, ⟨(-258623573 : ℚ) / 1152921504606846976, (258623571 : ℚ) / 1152921504606846976⟩], ![⟨(-17426690929 : ℚ) / 288230376151711744, (17426690665 : ℚ) / 288230376151711744⟩, ⟨(-2302293297 : ℚ) / 576460752303423488, (4604586577 : ℚ) / 1152921504606846976⟩, ⟨(-211528627 : ℚ) / 72057594037927936, (211528627 : ℚ) / 72057594037927936⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q3.state54, box54⟩

end ABCFlow.Leg3Tangent.Q3
