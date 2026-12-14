const PDFDocument = require('pdfkit');

function generarComprobantePDF(res, info, materias) {
    const doc = new PDFDocument({ margin: 45, size: 'LETTER' });

    res.setHeader('Content-Type', 'application/pdf');
    res.setHeader(
        'Content-Disposition',
        `attachment; filename="comprobante-inscripcion-${info.matricula_id}.pdf"`
    );

    doc.pipe(res);

    doc.fontSize(16).font('Helvetica-Bold').text('SISTEMA UNIVERSITARIO', { align: 'center' });
    doc.fontSize(13).text('Comprobante de Inscripción', { align: 'center' });
    doc.moveDown(1);

    doc.fontSize(10).font('Helvetica');
    doc.text(`Alumno: ${info.nombre} ${info.apellidos}`);
    doc.text(`Matrícula: ${info.matricula}`);
    doc.text(`Carrera: ${info.carrera}`);
    doc.text(`Periodo académico: ${info.periodo_nombre} (${info.periodo_clave})`);
    doc.text(`Fecha de registro: ${new Date(info.fecha_registro).toLocaleString('es-MX')}`);
    doc.moveDown(1);

    doc.font('Helvetica-Bold').text('Materias inscritas:');
    doc.moveDown(0.4);
    doc.font('Helvetica').fontSize(9.5);

    if (!materias || materias.length === 0) {
        doc.text('No hay materias registradas en esta inscripción.');
    } else {
        materias.forEach((item, idx) => {
            doc.text(
                `${idx + 1}. ${item.materia} | Grupo: ${item.grupo} | Créditos: ${item.creditos ?? 'N/D'}`
            );
            doc.text(`   Horarios: ${item.horarios || 'Por asignar'}`);
            doc.moveDown(0.3);
        });
    }

    doc.moveDown(0.6);
    doc.font('Helvetica-Bold').fontSize(10).text(`Total de materias inscritas: ${materias.length}`);

    doc.end();
}

module.exports = { generarComprobantePDF };