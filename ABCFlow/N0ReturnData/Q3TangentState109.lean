/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State109
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box109 : Fin 2 → JetChecker.Box := ![![⟨(-170672299327 : ℚ) / 576460752303423488, (341344599019 : ℚ) / 1152921504606846976⟩, ⟨(-19239029891 : ℚ) / 72057594037927936, (76956119567 : ℚ) / 288230376151711744⟩, ⟨(-132935455293 : ℚ) / 576460752303423488, (132935455291 : ℚ) / 576460752303423488⟩], ![⟨(-643362473149 : ℚ) / 288230376151711744, (2573449891447 : ℚ) / 1152921504606846976⟩, ⟨(-2042637862427 : ℚ) / 1152921504606846976, (2042637862423 : ℚ) / 1152921504606846976⟩, ⟨(-419310718037 : ℚ) / 288230376151711744, (838621436073 : ℚ) / 576460752303423488⟩]]

def state109 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state109, box109⟩

end ABCFlow.N0ReturnTangent.Q3
