import Eleicoes2026

/-!
# Rejeição de totalizações erradas

O kernel prova que a conferência de totalização falha quando as parcelas ou os totais são alterados.
Usa Roraima (governador), que tem poucas parcelas.
-/

namespace Eleicoes2026.Testes

open Eleicoes2026.Dados

/-- Soma um voto à primeira parcela do primeiro candidato do bloco. -/
def maisUmVoto : List PorCandidato → List PorCandidato
  | ⟨n, p :: ps⟩ :: resto => ⟨n, { p with votos := p.votos + 1 } :: ps⟩ :: resto
  | outro => outro

/-- Repete a primeira parcela do primeiro candidato do bloco. -/
def parcelaRepetida : List PorCandidato → List PorCandidato
  | ⟨n, p :: ps⟩ :: resto => ⟨n, p :: p :: ps⟩ :: resto
  | outro => outro

/-- Os dados reais conferem (mesmo teorema da biblioteca, repetido aqui como controle). -/
example : ConfereTotalizacao [Zonas.Governador.RR.turno1] Governador.RR.turno1 := by decide +kernel

/-- Um voto a mais numa única zona é rejeitado. -/
example : ¬ ConfereTotalizacao [maisUmVoto Zonas.Governador.RR.turno1] Governador.RR.turno1 := by
  decide +kernel

/-- Uma parcela repetida é rejeitada. -/
example : ¬ ConfereTotalizacao [parcelaRepetida Zonas.Governador.RR.turno1] Governador.RR.turno1 := by
  decide +kernel

/-- O mesmo bloco contado duas vezes é rejeitado. -/
example : ¬ ConfereTotalizacao [Zonas.Governador.RR.turno1, Zonas.Governador.RR.turno1] Governador.RR.turno1 := by
  decide +kernel

/-- Um bloco de outra unidade da Federação é rejeitado. -/
example : ¬ ConfereTotalizacao [Zonas.Governador.AC.turno1] Governador.RR.turno1 := by decide +kernel

/-- Sem bloco nenhum, os totais não conferem. -/
example : ¬ ConfereTotalizacao [] Governador.RR.turno1 := by decide +kernel

/-- Presidente: deixar o exterior de fora é rejeitado. -/
example : ¬ ConfereTotalizacao
    [Zonas.Presidente.AC.turno2, Zonas.Presidente.AL.turno2, Zonas.Presidente.AM.turno2,
     Zonas.Presidente.AP.turno2, Zonas.Presidente.BA.turno2, Zonas.Presidente.CE.turno2,
     Zonas.Presidente.DF.turno2, Zonas.Presidente.ES.turno2, Zonas.Presidente.GO.turno2,
     Zonas.Presidente.MA.turno2, Zonas.Presidente.MG.turno2, Zonas.Presidente.MS.turno2,
     Zonas.Presidente.MT.turno2, Zonas.Presidente.PA.turno2, Zonas.Presidente.PB.turno2,
     Zonas.Presidente.PE.turno2, Zonas.Presidente.PI.turno2, Zonas.Presidente.PR.turno2,
     Zonas.Presidente.RJ.turno2, Zonas.Presidente.RN.turno2, Zonas.Presidente.RO.turno2,
     Zonas.Presidente.RR.turno2, Zonas.Presidente.RS.turno2, Zonas.Presidente.SC.turno2,
     Zonas.Presidente.SE.turno2, Zonas.Presidente.SP.turno2, Zonas.Presidente.TO.turno2]
    Presidente.turno2 := by decide +kernel

end Eleicoes2026.Testes
