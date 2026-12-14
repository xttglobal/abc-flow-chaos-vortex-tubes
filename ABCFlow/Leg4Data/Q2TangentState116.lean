/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2State116
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def box116 : Fin 2 → JetChecker.Box := ![![⟨(-652829716949 : ℚ) / 1152921504606846976, (81603714627 : ℚ) / 144115188075855872⟩, ⟨(-173515295361 : ℚ) / 288230376151711744, (694061181439 : ℚ) / 1152921504606846976⟩, ⟨(-52955374379 : ℚ) / 144115188075855872, (423642995037 : ℚ) / 1152921504606846976⟩], ![⟨(-4689369752939 : ℚ) / 1152921504606846976, (4689369753091 : ℚ) / 1152921504606846976⟩, ⟨(-4668428635675 : ℚ) / 1152921504606846976, (583553579459 : ℚ) / 144115188075855872⟩, ⟨(-1392907413383 : ℚ) / 576460752303423488, (2785814826741 : ℚ) / 1152921504606846976⟩]]

def state116 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q2.state116, box116⟩

end ABCFlow.Leg4Tangent.Q2
