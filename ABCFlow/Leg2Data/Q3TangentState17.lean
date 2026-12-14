/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3State17
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def box17 : Fin 2 → JetChecker.Box := ![![⟨(-105961 : ℚ) / 288230376151711744, (423841 : ℚ) / 1152921504606846976⟩, ⟨(-10005 : ℚ) / 36028797018963968, (320161 : ℚ) / 1152921504606846976⟩, ⟨(-24575 : ℚ) / 288230376151711744, (24575 : ℚ) / 288230376151711744⟩], ![⟨(-53309015 : ℚ) / 576460752303423488, (106618027 : ℚ) / 1152921504606846976⟩, ⟨(-20150511 : ℚ) / 288230376151711744, (10075255 : ℚ) / 144115188075855872⟩, ⟨(-12257977 : ℚ) / 576460752303423488, (24515955 : ℚ) / 1152921504606846976⟩]]

def state17 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q3.state17, box17⟩

end ABCFlow.Leg2Tangent.Q3
