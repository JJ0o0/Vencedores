-- Dados de exemplo (PostgreSQL). Execute depois de schema.sql.

DO $$
DECLARE
    v_torneio INT;
    v_liga INT;
    v_azul INT;
    v_vermelho INT;
    v_sede INT;
    v_partida INT;
BEGIN
    INSERT INTO torneios (nome, descricao, data_inicio, data_final)
    VALUES ('Copa Vencedores', 'Exemplo de liga por pontos corridos', '2026-10-15', '2026-11-30')
    RETURNING id_torneio INTO v_torneio;

    INSERT INTO ligas (id_torneio, nome)
    VALUES (v_torneio, 'Liga Principal')
    RETURNING id_liga INTO v_liga;

    INSERT INTO times (nome, sigla, cidade)
    VALUES ('Time Azul', 'AZL', 'Aracaju')
    RETURNING id_time INTO v_azul;
    INSERT INTO times (nome, sigla, cidade)
    VALUES ('Time Vermelho', 'VRM', 'Aracaju')
    RETURNING id_time INTO v_vermelho;

    INSERT INTO jogadores (nome, id_time)
    VALUES ('Ana', v_azul), ('Bruno', v_azul),
           ('Carla', v_vermelho), ('Diego', v_vermelho);

    INSERT INTO liga_time (id_liga, id_time)
    VALUES (v_liga, v_azul), (v_liga, v_vermelho);

    INSERT INTO sedes (nome, endereco, capacidade)
    VALUES ('Ginásio Central', 'Centro, Aracaju - SE', 500)
    RETURNING id_sede INTO v_sede;

    INSERT INTO partidas
        (id_liga, id_time_mandante, id_time_visitante, id_sede, data_partida)
    VALUES (v_liga, v_azul, v_vermelho, v_sede, '2026-10-20 15:00:00')
    RETURNING id_partida INTO v_partida;

    UPDATE torneios SET status = 'EM_ANDAMENTO'
    WHERE id_torneio = v_torneio;

    CALL registrar_resultado(v_partida, 2, 1);
END;
$$;

SELECT * FROM classificacao_liga
ORDER BY pontos DESC, saldo_pontos DESC, pontos_pro DESC, time_nome ASC;
