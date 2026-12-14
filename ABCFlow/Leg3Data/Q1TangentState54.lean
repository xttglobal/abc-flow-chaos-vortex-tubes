/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State54
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box54 : Fin 2 → JetChecker.Box := ![![⟨(-247252661 : ℚ) / 288230376151711744, (989011381 : ℚ) / 1152921504606846976⟩, ⟨(-153422741 : ℚ) / 576460752303423488, (306845481 : ℚ) / 1152921504606846976⟩, ⟨(-258344067 : ℚ) / 1152921504606846976, (64586017 : ℚ) / 288230376151711744⟩], ![⟨(-34809187639 : ℚ) / 576460752303423488, (17404594009 : ℚ) / 288230376151711744⟩, ⟨(-2296508025 : ℚ) / 576460752303423488, (2296508027 : ℚ) / 576460752303423488⟩, ⟨(-1687232961 : ℚ) / 576460752303423488, (26363015 : ℚ) / 9007199254740992⟩]]

def state54 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state54, box54⟩

end ABCFlow.Leg3Tangent.Q1
