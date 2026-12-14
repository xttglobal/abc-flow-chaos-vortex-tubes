/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State86
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box86 : Fin 2 → JetChecker.Box := ![![⟨(-248658963495 : ℚ) / 1152921504606846976, (248658963911 : ℚ) / 1152921504606846976⟩, ⟨(-76700646457 : ℚ) / 1152921504606846976, (76700646465 : ℚ) / 1152921504606846976⟩, ⟨(-55827706787 : ℚ) / 1152921504606846976, (27913853393 : ℚ) / 576460752303423488⟩], ![⟨(-504916447617 : ℚ) / 288230376151711744, (1009832894579 : ℚ) / 576460752303423488⟩, ⟨(-148782642627 : ℚ) / 288230376151711744, (595130570499 : ℚ) / 1152921504606846976⟩, ⟨(-216372492851 : ℚ) / 576460752303423488, (54093123213 : ℚ) / 144115188075855872⟩]]

def state86 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state86, box86⟩

end ABCFlow.N0ReturnTangent.Q3
