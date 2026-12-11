# Totalização (etapa 6)

## O que o kernel confere

Para cada cargo e turno, a proposição `ConfereTotalizacao blocos totais` diz:

1. cada candidato aparece no máximo uma vez por bloco;
2. as parcelas de cada candidato estão em ordem estritamente crescente de (município, zona), logo nenhuma se repete;
3. todo candidato com parcela está na lista de totais;
4. para cada candidato, a soma das parcelas de todos os blocos é o total usado nas conferências de resultado.

Uma parcela é a soma dos votos nominais válidos do candidato num município e zona em
`votacao_candidato_munzona` (votos em trânsito já somados).

| Cargo | Blocos | Teoremas |
|---|---|---|
| Presidente | 27 UFs + exterior (`ZZ`), dois turnos | `Totalizacao.Presidente.turnos` |
| Governador | um bloco por UF | 27, em `Totalizacao.Governadores` |
| Senador | um bloco por UF | 27, em `Totalizacao.Senadores` |

Onde não houve segundo turno, o teorema confere também que não existe parcela de segundo turno.

Os teoremas fecham com `decide +kernel`: quem calcula é o kernel do Lean, sem `native_decide` e sem axioma além
dos três padrão.

## Medida do ensaio (11/12/2026, KVM 4, 2 threads)

- Presidente: cerca de 88 mil parcelas em 28 módulos; 51 s para compilar os dados e fechar o teorema.
- Listas com mais de algumas centenas de itens estouram a profundidade padrão do elaborador; os módulos gerados
  usam `set_option maxRecDepth 100000`. Isso afeta só a leitura do arquivo, não a conferência pelo kernel.

## O que ainda não está conferido

- Que as parcelas por município e zona são a soma das seções: etapa 7.
- Que a lista de municípios e zonas está completa. A conferência parte das linhas que o TSE publicou; a comparação
  com `detalhe_votacao_munzona` (quantidade de zonas e total de válidos) entra na auditoria da etapa 8.
