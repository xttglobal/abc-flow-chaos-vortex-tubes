/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-32229669487 : ℚ) / 144115188075855872, (128918678595 : ℚ) / 576460752303423488⟩, ⟨(-31330852133 : ℚ) / 576460752303423488, (62661704263 : ℚ) / 1152921504606846976⟩, ⟨(-19890289763 : ℚ) / 576460752303423488, (19890289765 : ℚ) / 576460752303423488⟩], ![⟨(-2417089991295 : ℚ) / 1152921504606846976, (2417089992633 : ℚ) / 1152921504606846976⟩, ⟨(-559756031587 : ℚ) / 1152921504606846976, (139939007897 : ℚ) / 288230376151711744⟩, ⟨(-177431058947 : ℚ) / 576460752303423488, (177431058947 : ℚ) / 576460752303423488⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state88, box88⟩

end ABCFlow.Leg3Tangent.Q1
