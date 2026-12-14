const db = require('../config/db');

function ejecutarKMeans(registros, k = 3, maxIter = 50) {
    if (!Array.isArray(registros) || registros.length === 0) {
        return {
            k,
            iteraciones: 0,
            inercia: 0,
            centroides: [],
            puntos: [],
            resumen_clusters: []
        };
    }

    const total = registros.length;
    const kEfectivo = Math.min(k, total);

    // Extraer matriz X = [promedio_bachillerato, ingreso_familiar_mensual, edad]
    const raw = registros.map((r) => [
        Number(r.promedio_bachillerato || 8.0),
        Number(r.ingreso_familiar_mensual || 10000),
        Number(r.edad || 18)
    ]);

    const mins = [0, 1, 2].map((col) => Math.min(...raw.map((row) => row[col])));
    const maxs = [0, 1, 2].map((col) => Math.max(...raw.map((row) => row[col])));

    const normalizar = (vec) =>
        vec.map((val, idx) => {
            const rango = maxs[idx] - mins[idx];
            return rango === 0 ? 0.5 : (val - mins[idx]) / rango;
        });

    const desnormalizar = (vecNorm) =>
        vecNorm.map((val, idx) => {
            const rango = maxs[idx] - mins[idx];
            return rango === 0 ? mins[idx] : mins[idx] + val * rango;
        });

    const distSq = (a, b) =>
        a.reduce((acc, v, i) => acc + Math.pow(v - b[i], 2), 0);

    const norm = raw.map(normalizar);

    // Inicialización determinista tipo K-Means++ (toma puntos más alejados entre sí)
    const centroides = [norm[0].slice()];
    while (centroides.length < kEfectivo) {
        let mejorIdx = 0;
        let mayorDist = -1;
        for (let i = 0; i < norm.length; i++) {
            const minDistCentro = Math.min(...centroides.map((c) => distSq(norm[i], c)));
            if (minDistCentro > mayorDist) {
                mayorDist = minDistCentro;
                mejorIdx = i;
            }
        }
        centroides.push(norm[mejorIdx].slice());
    }

    let asignaciones = new Array(total).fill(0);
    let iteraciones = 0;

    for (let iter = 0; iter < maxIter; iter++) {
        iteraciones = iter + 1;
        let cambios = 0;

        // Paso de asignación
        for (let i = 0; i < total; i++) {
            let mejorCluster = 0;
            let menorDist = Infinity;
            for (let c = 0; c < kEfectivo; c++) {
                const d = distSq(norm[i], centroides[c]);
                if (d < menorDist) {
                    menorDist = d;
                    mejorCluster = c;
                }
            }
            if (asignaciones[i] !== mejorCluster) {
                asignaciones[i] = mejorCluster;
                cambios++;
            }
        }

        // Paso de actualización de centroides
        const sumas = Array.from({ length: kEfectivo }, () => [0, 0, 0]);
        const conteos = new Array(kEfectivo).fill(0);

        for (let i = 0; i < total; i++) {
            const c = asignaciones[i];
            conteos[c]++;
            sumas[c][0] += norm[i][0];
            sumas[c][1] += norm[i][1];
            sumas[c][2] += norm[i][2];
        }

        for (let c = 0; c < kEfectivo; c++) {
            if (conteos[c] > 0) {
                centroides[c] = [
                    sumas[c][0] / conteos[c],
                    sumas[c][1] / conteos[c],
                    sumas[c][2] / conteos[c]
                ];
            }
        }

        if (cambios === 0) break;
    }

    // Ordenar clústeres de mayor a menor índice compuesto (promedio + ingreso) para etiquetas consistentes
    const indicesOrdenados = centroides
        .map((c, idx) => ({
            idx,
            score: c[0] * 0.6 + c[1] * 0.4
        }))
        .sort((a, b) => b.score - a.score)
        .map((item) => item.idx);

    const mapaOrden = new Map();
    indicesOrdenados.forEach((origIdx, nuevoIdx) => mapaOrden.set(origIdx, nuevoIdx));

    const etiquetasPerfil = [
        'Clúster 1: Alto Rendimiento y Solvencia',
        'Clúster 2: Mérito Académico / Apoyo Beca',
        'Clúster 3: Riesgo Académico y Socioeconómico'
    ];

    const centroidesOrdenados = indicesOrdenados.map((origIdx, nuevoIdx) => {
        const real = desnormalizar(centroides[origIdx]);
        return {
            cluster: nuevoIdx,
            etiqueta: etiquetasPerfil[nuevoIdx] || `Clúster ${nuevoIdx + 1}`,
            promedio_centroide: Number(real[0].toFixed(2)),
            ingreso_centroide: Number(real[1].toFixed(2)),
            edad_centroide: Number(real[2].toFixed(1))
        };
    });

    let inercia = 0;
    const puntos = registros.map((r, i) => {
        const origCluster = asignaciones[i];
        const cluster = mapaOrden.get(origCluster);
        inercia += distSq(norm[i], centroides[origCluster]);

        return {
            id: r.id,
            nombre: `${r.nombre} ${r.apellidos}`,
            carrera: r.carrera,
            municipio: r.municipio,
            estado_procedencia: r.estado_procedencia,
            estatus: r.estatus,
            edad: Number(r.edad),
            promedio: Number(r.promedio_bachillerato),
            ingreso: Number(r.ingreso_familiar_mensual),
            cluster,
            perfil: etiquetasPerfil[cluster] || `Clúster ${cluster + 1}`
        };
    });

    const resumen_clusters = centroidesOrdenados.map((cObj) => {
        const miembros = puntos.filter((p) => p.cluster === cObj.cluster);
        const totalMiembros = miembros.length;
        const aceptados = miembros.filter((m) => m.estatus === 'Aceptado').length;
        const rechazados = miembros.filter((m) => m.estatus === 'Rechazado').length;
        const pendientes = miembros.filter((m) => m.estatus === 'Pendiente').length;
        const dictaminados = aceptados + rechazados;
        const tasaAceptacion = dictaminados > 0 ? Number(((aceptados / dictaminados) * 100).toFixed(1)) : 0;

        return {
            ...cObj,
            total: totalMiembros,
            aceptados,
            rechazados,
            pendientes,
            tasa_aceptacion: tasaAceptacion
        };
    });

    return {
        k: kEfectivo,
        iteraciones,
        inercia: Number(inercia.toFixed(4)),
        centroides: centroidesOrdenados,
        puntos,
        resumen_clusters
    };
}

exports.getDashboardBI = async (req, res, next) => {
    try {
        const periodoId = req.query.periodo_id ? Number(req.query.periodo_id) : null;
        const programaId = req.query.programa_id ? Number(req.query.programa_id) : null;
        const fechaInicio = req.query.fecha_inicio ? String(req.query.fecha_inicio).trim() : null;
        const fechaFin = req.query.fecha_fin ? String(req.query.fecha_fin).trim() : null;

        const aspCondiciones = ['1 = 1'];
        const aspParams = [];
        if (programaId) {
            aspCondiciones.push('a.programa_id = ?');
            aspParams.push(programaId);
        }
        if (fechaInicio) {
            aspCondiciones.push('DATE(a.fecha_postulacion) >= ?');
            aspParams.push(fechaInicio);
        }
        if (fechaFin) {
            aspCondiciones.push('DATE(a.fecha_postulacion) <= ?');
            aspParams.push(fechaFin);
        }
        const whereAsp = aspCondiciones.join(' AND ');

        // 1. KPIs de aspirantes + promedios socioeconómicos
        const [kpiAspRows] = await db.query(
            `SELECT
                COUNT(*) AS total_aspirantes,
                COALESCE(SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END), 0) AS aceptados,
                COALESCE(SUM(CASE WHEN a.estatus = 'Rechazado' THEN 1 ELSE 0 END), 0) AS rechazados,
                COALESCE(SUM(CASE WHEN a.estatus = 'Pendiente' THEN 1 ELSE 0 END), 0) AS pendientes,
                ROUND(COALESCE(AVG(a.promedio_bachillerato), 0), 2) AS promedio_general,
                ROUND(COALESCE(AVG(a.ingreso_familiar_mensual), 0), 2) AS ingreso_promedio,
                ROUND(COALESCE(AVG(a.edad), 0), 1) AS edad_promedio
             FROM aspirantes a
             WHERE ${whereAsp}`,
            aspParams
        );

        const totalAspirantes = Number(kpiAspRows[0]?.total_aspirantes || 0);
        const aceptados = Number(kpiAspRows[0]?.aceptados || 0);
        const rechazados = Number(kpiAspRows[0]?.rechazados || 0);
        const pendientes = Number(kpiAspRows[0]?.pendientes || 0);
        const dictaminados = aceptados + rechazados;
        const tasaAceptacion = dictaminados > 0
            ? Number(((aceptados / dictaminados) * 100).toFixed(2))
            : 0;

        // 2. KPI de alumnos
        const alumnoCondiciones = ["(asp.id IS NULL OR asp.estatus = 'Aceptado')"];
        const alumnoParams = [];
        if (programaId) {
            alumnoCondiciones.push('al.programa_id = ?');
            alumnoParams.push(programaId);
        }
        const [kpiAlumnosRows] = await db.query(
            `SELECT COUNT(*) AS total_alumnos
             FROM alumnos al
             LEFT JOIN aspirantes asp ON al.aspirante_id = asp.id
             WHERE ${alumnoCondiciones.join(' AND ')}`,
            alumnoParams
        );

        // 3. KPI de matrículas
        const matCondiciones = ['1 = 1'];
        const matParams = [];
        if (periodoId) {
            matCondiciones.push('m.periodo_id = ?');
            matParams.push(periodoId);
        }
        if (programaId) {
            matCondiciones.push('al.programa_id = ?');
            matParams.push(programaId);
        }
        if (fechaInicio) {
            matCondiciones.push('DATE(m.fecha_registro) >= ?');
            matParams.push(fechaInicio);
        }
        if (fechaFin) {
            matCondiciones.push('DATE(m.fecha_registro) <= ?');
            matParams.push(fechaFin);
        }

        const [kpiMatRows] = await db.query(
            `SELECT COUNT(*) AS total_matriculas
             FROM matriculas m
             INNER JOIN alumnos al ON m.alumno_id = al.id
             WHERE ${matCondiciones.join(' AND ')}`,
            matParams
        );

        // 4. KPI de catálogo
        const [kpiCatalogoRows] = await db.query(
            `SELECT
                (SELECT COUNT(*) FROM materias ${programaId ? 'WHERE programa_id = ?' : ''}) AS total_materias,
                (SELECT COUNT(*) FROM grupos g INNER JOIN materias m ON g.materia_id = m.id ${programaId ? 'WHERE m.programa_id = ?' : ''}) AS total_grupos`,
            programaId ? [programaId, programaId] : []
        );

        // Gráficas base (vista ejecutiva)
        const [grafAspirantesPorCarrera] = await db.query(
            `SELECT p.id, p.nombre AS carrera, COUNT(a.id) AS total
             FROM programas p
             LEFT JOIN aspirantes a ON p.id = a.programa_id
                ${fechaInicio ? 'AND DATE(a.fecha_postulacion) >= ?' : ''}
                ${fechaFin ? 'AND DATE(a.fecha_postulacion) <= ?' : ''}
             ${programaId ? 'WHERE p.id = ?' : ''}
             GROUP BY p.id, p.nombre
             ORDER BY total DESC, p.id ASC`,
            [
                ...(fechaInicio ? [fechaInicio] : []),
                ...(fechaFin ? [fechaFin] : []),
                ...(programaId ? [programaId] : [])
            ]
        );

        const grafEstadosAdmision = [
            { estado: 'Aceptados', total: aceptados },
            { estado: 'Rechazados', total: rechazados },
            { estado: 'Pendientes', total: pendientes }
        ];

        const [grafAspirantesPorMes] = await db.query(
            `SELECT DATE_FORMAT(a.fecha_postulacion, '%Y-%m') AS mes, COUNT(*) AS total
             FROM aspirantes a
             WHERE ${whereAsp}
             GROUP BY DATE_FORMAT(a.fecha_postulacion, '%Y-%m')
             ORDER BY mes ASC`,
            aspParams
        );

        const [grafMateriasDemanda] = await db.query(
            `SELECT
                m.id,
                m.nombre AS materia,
                p.nombre AS carrera,
                COUNT(md.id) AS inscripciones
             FROM materias m
             INNER JOIN programas p ON m.programa_id = p.id
             INNER JOIN grupos g ON m.id = g.materia_id
             INNER JOIN matricula_detalle md ON g.id = md.grupo_id
             INNER JOIN matriculas mat ON md.matricula_id = mat.id
             INNER JOIN alumnos al ON mat.alumno_id = al.id
             WHERE 1 = 1
                ${periodoId ? 'AND mat.periodo_id = ?' : ''}
                ${programaId ? 'AND m.programa_id = ?' : ''}
                ${fechaInicio ? 'AND DATE(mat.fecha_registro) >= ?' : ''}
                ${fechaFin ? 'AND DATE(mat.fecha_registro) <= ?' : ''}
             GROUP BY m.id, m.nombre, p.nombre
             HAVING inscripciones > 0
             ORDER BY inscripciones DESC, m.nombre ASC
             LIMIT 10`,
            [
                ...(periodoId ? [periodoId] : []),
                ...(programaId ? [programaId] : []),
                ...(fechaInicio ? [fechaInicio] : []),
                ...(fechaFin ? [fechaFin] : [])
            ]
        );

        const [grafTasaPorCarrera] = await db.query(
            `SELECT
                p.id,
                p.nombre AS carrera,
                COALESCE(SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END), 0) AS aceptados,
                COALESCE(SUM(CASE WHEN a.estatus = 'Rechazado' THEN 1 ELSE 0 END), 0) AS rechazados,
                CASE
                    WHEN COALESCE(SUM(CASE WHEN a.estatus IN ('Aceptado', 'Rechazado') THEN 1 ELSE 0 END), 0) > 0
                    THEN ROUND(
                        (COALESCE(SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END), 0) /
                         COALESCE(SUM(CASE WHEN a.estatus IN ('Aceptado', 'Rechazado') THEN 1 ELSE 0 END), 0)) * 100,
                        2
                    )
                    ELSE 0
                END AS tasa_aceptacion
             FROM programas p
             LEFT JOIN aspirantes a ON p.id = a.programa_id
                ${fechaInicio ? 'AND DATE(a.fecha_postulacion) >= ?' : ''}
                ${fechaFin ? 'AND DATE(a.fecha_postulacion) <= ?' : ''}
             ${programaId ? 'WHERE p.id = ?' : ''}
             GROUP BY p.id, p.nombre
             ORDER BY p.id ASC`,
            [
                ...(fechaInicio ? [fechaInicio] : []),
                ...(fechaFin ? [fechaFin] : []),
                ...(programaId ? [programaId] : [])
            ]
        );

        const [grafMatriculasPorPeriodo] = await db.query(
            `SELECT
                pa.id,
                pa.clave AS periodo,
                pa.nombre AS periodo_nombre,
                COUNT(m.id) AS total_matriculas
             FROM periodos_academicos pa
             LEFT JOIN matriculas m ON pa.id = m.periodo_id
                ${programaId ? 'AND m.alumno_id IN (SELECT id FROM alumnos WHERE programa_id = ?)' : ''}
                ${fechaInicio ? 'AND DATE(m.fecha_registro) >= ?' : ''}
                ${fechaFin ? 'AND DATE(m.fecha_registro) <= ?' : ''}
             ${periodoId ? 'WHERE pa.id = ?' : ''}
             GROUP BY pa.id, pa.clave, pa.nombre
             ORDER BY pa.fecha_inicio ASC, pa.id ASC`,
            [
                ...(programaId ? [programaId] : []),
                ...(fechaInicio ? [fechaInicio] : []),
                ...(fechaFin ? [fechaFin] : []),
                ...(periodoId ? [periodoId] : [])
            ]
        );

        // Análisis riguroso multivariable (municipios, estados, ingresos y K-Means)
        const [aspirantesDetalle] = await db.query(
            `SELECT
                a.id,
                a.nombre,
                a.apellidos,
                a.edad,
                a.municipio,
                a.estado_procedencia,
                a.promedio_bachillerato,
                a.ingreso_familiar_mensual,
                a.estatus,
                p.nombre AS carrera
             FROM aspirantes a
             INNER JOIN programas p ON a.programa_id = p.id
             WHERE ${whereAsp}
             ORDER BY a.id ASC`,
            aspParams
        );

        const kmeans = ejecutarKMeans(aspirantesDetalle, 3);

        // Procedencia por municipio (Top 10 municipios con promedio e ingreso)
        const [grafPorMunicipio] = await db.query(
            `SELECT
                a.municipio,
                a.estado_procedencia,
                COUNT(*) AS total,
                SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END) AS aceptados,
                ROUND(AVG(a.promedio_bachillerato), 2) AS promedio_bachillerato,
                ROUND(AVG(a.ingreso_familiar_mensual), 0) AS ingreso_promedio
             FROM aspirantes a
             WHERE ${whereAsp}
             GROUP BY a.municipio, a.estado_procedencia
             ORDER BY total DESC, aceptados DESC
             LIMIT 10`,
            aspParams
        );

        // Procedencia por estado (Puebla vs estados vecinos)
        const [grafPorEstado] = await db.query(
            `SELECT
                a.estado_procedencia AS estado,
                COUNT(*) AS total,
                SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END) AS aceptados,
                ROUND(AVG(a.promedio_bachillerato), 2) AS promedio_bachillerato,
                ROUND(AVG(a.ingreso_familiar_mensual), 0) AS ingreso_promedio
             FROM aspirantes a
             WHERE ${whereAsp}
             GROUP BY a.estado_procedencia
             ORDER BY total DESC`,
            aspParams
        );

        // Segmentación socioeconómica: Ingreso familiar vs Viabilidad de pago y estatus
        const [grafSocioeconomico] = await db.query(
            `SELECT
                CASE
                    WHEN a.ingreso_familiar_mensual < 9000 THEN 'Bajo (< $9,000)'
                    WHEN a.ingreso_familiar_mensual < 18000 THEN 'Medio-Bajo ($9k - $17.9k)'
                    WHEN a.ingreso_familiar_mensual < 26000 THEN 'Medio-Alto ($18k - $25.9k)'
                    ELSE 'Alto (>= $26,000)'
                END AS segmento_ingreso,
                COUNT(*) AS total,
                SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END) AS aceptados,
                SUM(CASE WHEN a.estatus = 'Rechazado' THEN 1 ELSE 0 END) AS rechazados,
                ROUND(AVG(a.promedio_bachillerato), 2) AS promedio_grupo
             FROM aspirantes a
             WHERE ${whereAsp}
             GROUP BY segmento_ingreso
             ORDER BY MIN(a.ingreso_familiar_mensual) ASC`,
            aspParams
        );

        // Rendimiento académico: Rango de promedio bachillerato vs Tasa de aceptación
        const [grafRendimientoAceptacion] = await db.query(
            `SELECT
                CASE
                    WHEN a.promedio_bachillerato < 7.5 THEN '6.0 - 7.4 (Riesgo)'
                    WHEN a.promedio_bachillerato < 8.5 THEN '7.5 - 8.4 (Regular)'
                    WHEN a.promedio_bachillerato < 9.2 THEN '8.5 - 9.1 (Competitivo)'
                    ELSE '9.2 - 10.0 (Excelencia)'
                END AS rango_promedio,
                COUNT(*) AS total,
                SUM(CASE WHEN a.estatus = 'Aceptado' THEN 1 ELSE 0 END) AS aceptados,
                SUM(CASE WHEN a.estatus = 'Rechazado' THEN 1 ELSE 0 END) AS rechazados,
                ROUND(AVG(a.ingreso_familiar_mensual), 0) AS ingreso_promedio
             FROM aspirantes a
             WHERE ${whereAsp}
             GROUP BY rango_promedio
             ORDER BY MIN(a.promedio_bachillerato) ASC`,
            aspParams
        );

        return res.json({
            kpis: {
                total_aspirantes: totalAspirantes,
                aceptados,
                rechazados,
                pendientes,
                total_alumnos: Number(kpiAlumnosRows[0]?.total_alumnos || 0),
                total_matriculas: Number(kpiMatRows[0]?.total_matriculas || 0),
                tasa_aceptacion: tasaAceptacion,
                total_materias: Number(kpiCatalogoRows[0]?.total_materias || 0),
                total_grupos: Number(kpiCatalogoRows[0]?.total_grupos || 0),
                promedio_general: Number(kpiAspRows[0]?.promedio_general || 0),
                ingreso_promedio: Number(kpiAspRows[0]?.ingreso_promedio || 0),
                edad_promedio: Number(kpiAspRows[0]?.edad_promedio || 0)
            },
            graficas: {
                aspirantes_por_carrera: grafAspirantesPorCarrera,
                estados_admision: grafEstadosAdmision,
                aspirantes_por_mes: grafAspirantesPorMes,
                materias_mayor_demanda: grafMateriasDemanda,
                tasa_aceptacion_por_carrera: grafTasaPorCarrera,
                matriculas_por_periodo: grafMatriculasPorPeriodo
            },
            analisis_riguroso: {
                kmeans,
                por_municipio: grafPorMunicipio,
                por_estado: grafPorEstado,
                socioeconomico: grafSocioeconomico,
                rendimiento_aceptacion: grafRendimientoAceptacion
            }
        });
    } catch (err) {
        return next(err);
    }
};