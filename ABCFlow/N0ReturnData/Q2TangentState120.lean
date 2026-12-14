/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1160780350633 : ℚ) / 576460752303423488, (1160780350073 : ℚ) / 576460752303423488⟩, ⟨(-258688421019 : ℚ) / 288230376151711744, (258688421019 : ℚ) / 288230376151711744⟩, ⟨(-361544094239 : ℚ) / 1152921504606846976, (361544094233 : ℚ) / 1152921504606846976⟩], ![⟨(-15133973469281 : ℚ) / 1152921504606846976, (7566986734861 : ℚ) / 576460752303423488⟩, ⟨(-1651369583231 : ℚ) / 288230376151711744, (412842395807 : ℚ) / 72057594037927936⟩, ⟨(-2270940186109 : ℚ) / 1152921504606846976, (2270940186105 : ℚ) / 1152921504606846976⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state120, box120⟩

end ABCFlow.N0ReturnTangent.Q2
