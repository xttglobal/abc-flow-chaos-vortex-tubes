/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State127
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box127 : Fin 2 → JetChecker.Box := ![![⟨(-5682272688779 : ℚ) / 1152921504606846976, (5682272688775 : ℚ) / 1152921504606846976⟩, ⟨(-368744836657 : ℚ) / 576460752303423488, (184372418323 : ℚ) / 288230376151711744⟩, ⟨(-200619863541 : ℚ) / 1152921504606846976, (50154965883 : ℚ) / 288230376151711744⟩], ![⟨(-36787053071963 : ℚ) / 1152921504606846976, (36787053072351 : ℚ) / 1152921504606846976⟩, ⟨(-2340202296061 : ℚ) / 576460752303423488, (4680404592143 : ℚ) / 1152921504606846976⟩, ⟨(-626324724301 : ℚ) / 576460752303423488, (1252649448609 : ℚ) / 1152921504606846976⟩]]

def state127 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state127, box127⟩

end ABCFlow.N0ReturnTangent.Q0
