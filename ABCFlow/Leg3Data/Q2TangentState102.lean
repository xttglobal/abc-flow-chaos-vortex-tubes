/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-482342050575 : ℚ) / 1152921504606846976, (120585511855 : ℚ) / 288230376151711744⟩, ⟨(-142547005951 : ℚ) / 1152921504606846976, (71273502971 : ℚ) / 576460752303423488⟩, ⟨(-59738865831 : ℚ) / 1152921504606846976, (59738865831 : ℚ) / 1152921504606846976⟩], ![⟨(-34472536465 : ℚ) / 9007199254740992, (4412484667859 : ℚ) / 1152921504606846976⟩, ⟨(-565047847785 : ℚ) / 576460752303423488, (1130095695563 : ℚ) / 1152921504606846976⟩, ⟨(-3493460259 : ℚ) / 9007199254740992, (3493460259 : ℚ) / 9007199254740992⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state102, box102⟩

end ABCFlow.Leg3Tangent.Q2
