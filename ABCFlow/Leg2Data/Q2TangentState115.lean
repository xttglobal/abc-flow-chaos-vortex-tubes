/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-161597616589 : ℚ) / 288230376151711744, (161597616789 : ℚ) / 288230376151711744⟩, ⟨(-610321781749 : ℚ) / 1152921504606846976, (152580445439 : ℚ) / 288230376151711744⟩, ⟨(-341689977491 : ℚ) / 1152921504606846976, (85422494377 : ℚ) / 288230376151711744⟩], ![⟨(-4724854657123 : ℚ) / 1152921504606846976, (2362427328535 : ℚ) / 576460752303423488⟩, ⟨(-1060276917991 : ℚ) / 288230376151711744, (4241107671979 : ℚ) / 1152921504606846976⟩, ⟨(-2326751608173 : ℚ) / 1152921504606846976, (2326751608177 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state115, box115⟩

end ABCFlow.Leg2Tangent.Q2
