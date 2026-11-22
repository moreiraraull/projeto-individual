var database = require("../database/config");

function buscarInstrumentos(idUsuario) {

    var instrucaoSql = `SELECT
                        instrumento,
                        COUNT(fk_musica) AS 'qtd_musicas'
                        FROM repertorio
                        WHERE fk_usuario = ${idUsuario}
                        GROUP BY instrumento;`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

function buscarProgresso(idUsuario) {

    // Quantas músicas o usuário dominou em cada dia
    var instrucaoSql = `SELECT DATE_FORMAT(data_atualizacao, '%Y-%m-%d') AS dia,
                        COUNT(id) AS qtd_dominadas
                        FROM repertorio
                        WHERE fk_usuario = ${idUsuario}
                        AND progresso = 3
                        GROUP BY dia
                        ORDER BY dia;`;

    console.log("Executando a instrução SQL: \n" + instrucaoSql);
    return database.executar(instrucaoSql);
}

module.exports = {
    buscarInstrumentos,
    buscarProgresso
}
