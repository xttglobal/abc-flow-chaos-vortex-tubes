/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticData.State55
import ABCFlow.RectangleTrace

set_option autoImplicit false

namespace ABCFlow.M0QuadraticTangentTrace

def box55 : Fin 2 → JetChecker.Box := ![![⟨(-4624749029 : ℚ) / 288230376151711744, (2312374423 : ℚ) / 144115188075855872⟩, ⟨(-2721553567 : ℚ) / 576460752303423488, (2721553563 : ℚ) / 576460752303423488⟩, ⟨(-4635054555 : ℚ) / 1152921504606846976, (2317527277 : ℚ) / 576460752303423488⟩], ![⟨(-326321468577 : ℚ) / 288230376151711744, (1305285873121 : ℚ) / 1152921504606846976⟩, ⟨(-42656751525 : ℚ) / 576460752303423488, (10664187881 : ℚ) / 144115188075855872⟩, ⟨(-65522976243 : ℚ) / 1152921504606846976, (32761488121 : ℚ) / 576460752303423488⟩]]

def state55 : QuadraticTangentState := ⟨M0QuadraticTrace.state55, box55⟩

end ABCFlow.M0QuadraticTangentTrace
