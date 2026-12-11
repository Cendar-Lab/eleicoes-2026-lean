/-!
# Regra de eleição majoritária

Modelo da regra aplicada em 2026 a presidente, governador e senador.

* Presidente e governador (Constituição, arts. 77, §§ 2º e 3º, 28 e, para o Distrito Federal, 32, § 2º): é eleito quem obtém a maioria absoluta dos
  votos válidos, não computados os brancos e os nulos; se ninguém a alcança, os dois mais votados vão ao segundo
  turno, e vence quem obtém a maioria dos votos válidos.
* Senador (Constituição, art. 46): princípio majoritário. Em 2026 cada unidade da Federação renovou duas vagas, e
  são eleitos os dois mais votados.

Escolhas de modelagem, declaradas:

* `Votacao.votos` é o total de votos nominais válidos do candidato. Brancos e nulos não entram na lista.
* O candidato é identificado pelo número na urna.
* Empate na disputa de vaga não é resolvido aqui: as definições exigem vantagem estrita sobre os demais. O
  desempate por idade (art. 77, § 5º) só entra no modelo se algum caso real de 2026 precisar dele.
-/

namespace Eleicoes2026

/-- Votação nominal válida de um candidato numa circunscrição. -/
structure Votacao where
  /-- Número do candidato na urna. -/
  numero : Nat
  /-- Votos nominais válidos. -/
  votos : Nat
  deriving DecidableEq, Repr

/-- Total de votos válidos: soma dos votos nominais válidos dos candidatos. -/
def validos : List Votacao → Nat
  | [] => 0
  | c :: resto => c.votos + validos resto

/-- Maioria absoluta dos votos válidos: mais da metade deles. -/
def MaioriaAbsoluta (l : List Votacao) (c : Votacao) : Prop :=
  c ∈ l ∧ validos l < 2 * c.votos

/-- Ninguém alcançou a maioria absoluta. -/
def SemMaioriaAbsoluta (l : List Votacao) : Prop :=
  ∀ c, c ∈ l → ¬ validos l < 2 * c.votos

/-- `a` e `b` são os dois mais votados: `a` não tem menos votos que `b`, e todo outro candidato tem menos votos
que `b`. -/
def DoisMaisVotados (l : List Votacao) (a b : Votacao) : Prop :=
  a ∈ l ∧ b ∈ l ∧ a.numero ≠ b.numero ∧ b.votos ≤ a.votos ∧
    ∀ d, d ∈ l → d.numero ≠ a.numero → d.numero ≠ b.numero → d.votos < b.votos

/-- Resultado de primeiro turno em que `a` e `b` vão ao segundo turno. -/
def VaoAoSegundoTurno (l : List Votacao) (a b : Votacao) : Prop :=
  SemMaioriaAbsoluta l ∧ DoisMaisVotados l a b

instance (l : List Votacao) (c : Votacao) : Decidable (MaioriaAbsoluta l c) := by
  unfold MaioriaAbsoluta; exact inferInstance

instance (l : List Votacao) : Decidable (SemMaioriaAbsoluta l) := by
  unfold SemMaioriaAbsoluta; exact inferInstance

instance (l : List Votacao) (a b : Votacao) : Decidable (DoisMaisVotados l a b) := by
  unfold DoisMaisVotados; exact inferInstance

instance (l : List Votacao) (a b : Votacao) : Decidable (VaoAoSegundoTurno l a b) := by
  unfold VaoAoSegundoTurno; exact inferInstance

/-- Nenhum candidato tem mais votos que o total de válidos. -/
theorem votos_le_validos {l : List Votacao} {c : Votacao} (h : c ∈ l) : c.votos ≤ validos l := by
  induction l with
  | nil => cases h
  | cons a t ih =>
    simp only [validos]
    rcases List.mem_cons.mp h with hca | hct
    · subst hca; omega
    · have := ih hct; omega

/-- Dois candidatos de números diferentes somam, no máximo, o total de válidos. -/
theorem soma_dois_le_validos {l : List Votacao} {c d : Votacao} (hc : c ∈ l) (hd : d ∈ l)
    (hne : c.numero ≠ d.numero) : c.votos + d.votos ≤ validos l := by
  induction l with
  | nil => cases hc
  | cons a t ih =>
    simp only [validos]
    rcases List.mem_cons.mp hc with hca | hct
    · rcases List.mem_cons.mp hd with hda | hdt
      · subst hca; subst hda; exact absurd rfl hne
      · have := votos_le_validos hdt; subst hca; omega
    · rcases List.mem_cons.mp hd with hda | hdt
      · have := votos_le_validos hct; subst hda; omega
      · have := ih hct hdt; omega

/-- No máximo um candidato alcança a maioria absoluta. -/
theorem maioria_absoluta_unica {l : List Votacao} {c d : Votacao} (hc : MaioriaAbsoluta l c)
    (hd : MaioriaAbsoluta l d) : c.numero = d.numero := by
  apply Decidable.byContradiction
  intro hne
  have h := soma_dois_le_validos hc.1 hd.1 hne
  have h1 := hc.2
  have h2 := hd.2
  omega

/-- Quem alcança a maioria absoluta tem mais votos que qualquer outro candidato. -/
theorem maioria_absoluta_mais_votado {l : List Votacao} {c d : Votacao} (hc : MaioriaAbsoluta l c)
    (hd : d ∈ l) (hne : d.numero ≠ c.numero) : d.votos < c.votos := by
  have h := soma_dois_le_validos hc.1 hd (Ne.symm hne)
  have h1 := hc.2
  omega

/-- Eleição em primeiro turno e ida ao segundo turno se excluem. -/
theorem maioria_absoluta_exclui_segundo_turno {l : List Votacao} {c a b : Votacao}
    (hc : MaioriaAbsoluta l c) : ¬ VaoAoSegundoTurno l a b :=
  fun h => h.1 c hc.1 hc.2

/-- Os dois mais votados são determinados pela votação: dois pares que satisfazem a definição têm os mesmos
números. -/
theorem dois_mais_votados_unicos {l : List Votacao} {a b a' b' : Votacao} (h : DoisMaisVotados l a b)
    (h' : DoisMaisVotados l a' b') :
    (a'.numero = a.numero ∨ a'.numero = b.numero) ∧ (b'.numero = a.numero ∨ b'.numero = b.numero) := by
  obtain ⟨ha, hb, hab, hord, hdem⟩ := h
  obtain ⟨ha', hb', hab', hord', hdem'⟩ := h'
  have h1 := hdem' a ha
  have h2 := hdem' b hb
  have h3 := hdem a' ha'
  have h4 := hdem b' hb'
  omega

/-- Num segundo turno com dois candidatos, o mais votado tem a maioria dos votos válidos. -/
theorem maioria_entre_dois {a b : Votacao} (h : b.votos < a.votos) : MaioriaAbsoluta [a, b] a := by
  refine ⟨List.mem_cons_self, ?_⟩
  simp only [validos]
  omega

/-- Num segundo turno com dois candidatos, quem tem a maioria é o mais votado. -/
theorem maioria_entre_dois_inv {a b : Votacao} (h : MaioriaAbsoluta [a, b] a) : b.votos < a.votos := by
  have h1 := h.2
  simp only [validos] at h1
  omega

end Eleicoes2026
