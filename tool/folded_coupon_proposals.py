"""Synthetic design proposals, not production templates or operational coupons.

Run with the bundled Python (reportlab). Render the resulting PDFs with Poppler.
Print the three-page deliverable on Letter, one side, actual size / 100 percent.
"""
from pathlib import Path
from xml.sax.saxutils import escape

from reportlab.pdfgen import canvas
from reportlab.lib.colors import HexColor, Color, white, black
from reportlab.lib.pagesizes import letter
from reportlab.lib.units import mm
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.platypus import Paragraph
from reportlab.lib.styles import ParagraphStyle
from reportlab.graphics.barcode.code128 import Code128

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / 'output/pdf'
TMP = ROOT / 'tmp/pdfs'
OUT.mkdir(parents=True, exist_ok=True)
TMP.mkdir(parents=True, exist_ok=True)
for name, source in [('Noto', 'Regular'), ('NotoBold', 'Bold')]:
    pdfmetrics.registerFont(TTFont(name, ROOT / f'assets/fonts/NotoSans-{source}.ttf'))

INK = HexColor('#1C2928')
MUTED = HexColor('#54635F')
DESIGNS = [
    dict(name='Compacto', number='01', count=3, w=95*mm, h=80*mm,
         accent=HexColor('#225841'), tint=HexColor('#EFF5F0'),
         note='Buen equilibrio entre tamaño y rendimiento.',
         opened='190 × 80 mm', closed='95 × 80 mm', fold='vertical'),
    dict(name='Libreto', number='02', count=2, w=95*mm, h=120*mm,
         accent=HexColor('#223C55'), tint=HexColor('#F5F1E8'),
         note='Más espacio y lectura cómoda. Recomendado.',
         opened='190 × 120 mm', closed='95 × 120 mm', fold='vertical'),
    dict(name='Bolsillo', number='03', count=4, w=92*mm, h=60*mm,
         accent=HexColor('#252525'), tint=HexColor('#F4F4F1'),
         note='Formato pequeño, pensado para ahorrar papel.',
         opened='92 × 120 mm', closed='92 × 60 mm', fold='horizontal'),
]


def rect(c, x, y, w, h, fill, stroke=None, width=.5):
    c.setFillColor(fill)
    c.setStrokeColor(stroke or fill)
    c.setLineWidth(width)
    c.rect(x, y, w, h, fill=1, stroke=int(stroke is not None))


def text(c, s, x, y, size=8, bold=False, color=INK):
    c.setFont('NotoBold' if bold else 'Noto', size)
    c.setFillColor(color)
    c.drawString(x, y, s)


class Flow:
    def __init__(self, c, x, y, w, bottom):
        self.c, self.x, self.y, self.w, self.bottom = c, x, y, w, bottom

    def add(self, s, size=8, bold=False, color=INK, after=3, leading=None):
        p = Paragraph(escape(s), ParagraphStyle(
            'p', fontName='NotoBold' if bold else 'Noto', fontSize=size,
            leading=leading or size*1.25, textColor=color))
        _, height = p.wrap(self.w, 1000)
        assert self.y-height >= self.bottom, f'Overflow: {s}, {self.y-height} < {self.bottom}'
        p.drawOn(self.c, self.x, self.y-height)
        self.y -= height+after

    def gap(self, h):
        self.y -= h


def face(c, d, x, y, side, code):
    w, h = d['w'], d['h']
    c.saveState()
    rect(c, x, y, w, h, white)
    pad = 6*mm
    small = d['name'] == 'Bolsillo'
    big = d['name'] == 'Libreto'
    f = Flow(c, x+pad, y+h-pad, w-2*pad, y+5*mm)
    if side == 'front':
        if big:
            rect(c, x, y+h-40*mm, w, 40*mm, d['accent'])
            f.add('NEGOCIO DE EJEMPLO', 16, True, white, after=5)
            f.add('Comida preparada al momento.', 9, color=white)
            f.y = y+h-48*mm
        else:
            rect(c, x, y+h-2*mm, w, 2*mm, d['accent'])
            f.add('NEGOCIO DE EJEMPLO', 11 if small else 13, True, after=2)
            f.add('Comida preparada al momento.', 7.2 if small else 8, after=5)
        f.add('TORTA DE REGALO', 7.2 if small else 8, True, d['accent'], after=3)
        f.add('Una torta de preparación especial', 16 if small else (23 if big else 20),
              True, d['accent'], after=5, leading=18 if small else (27 if big else 23))
        f.add('Ejemplo sintético. Incluye la preparación descrita en este cupón.',
              7.2 if small else 8.5, after=5)
        f.add('Vigencia: 04/12/2026 al 31/12/2026 (inclusive)',
              7.2 if small else 8, True, after=3)
        f.add('Distribuidor: Distribuidor sintético 1', 7.2 if small else 8, after=4)
        if big:
            f.gap(8)
            f.add('Datos de canje y condiciones al reverso.', 8, color=MUTED)
        text(c, 'MUESTRA SIN VALOR · NO CANJEABLE', x+pad, y+3*mm, 6, True, MUTED)
    else:
        rect(c, x, y+h-2*mm, w, 2*mm, d['accent'])
        f.add('DATOS PARA TU VISITA', 8 if small else 10, True, d['accent'], after=5)
        size = 7.2 if small else (9 if big else 8)
        for label, value in [
            ('Dirección', 'Dirección registrada del negocio'),
            ('Horario de atención', 'Horario registrado del negocio'),
            ('Teléfono', 'Teléfono registrado del negocio'),
        ]:
            f.add(f'{label}: {value}', size, after=3 if small else 5)
        f.add('Condiciones: Presentar este cupón completo antes de caducar. '
              'No acumulable. Sujeto a los horarios del establecimiento.',
              7 if small else (9 if big else 8), after=4)
        f.add('Válido para un solo uso. Las copias comparten el mismo cupón.',
              6.7 if small else 7.4, after=4)
        # Reserved, non-redeemable sample; never generate production identities.
        bh = 22 if small else (38 if big else 29)
        bw = .84 if small else .94
        barcode = Code128(code, barWidth=bw, barHeight=bh, quiet=True,
                          lquiet=12, rquiet=12)
        bx = x+(w-barcode.width)/2
        by = y+12*mm
        assert f.y >= by+bh+3, f'Barcode overlaps text in {d["name"]}'
        c.setFillColor(black)
        c.setStrokeColor(black)
        barcode.drawOn(c, bx, by)
        c.setFillColor(INK)
        c.setFont('NotoBold', 9 if small else 11)
        c.drawCentredString(x+w/2, y+7.8*mm, code)
        text(c, 'MUESTRA SIN VALOR · NO CANJEABLE', x+pad, y+3*mm, 6, True, MUTED)
    c.restoreState()


def cut_and_fold(c, x, y, w, h, axis):
    c.saveState()
    c.setStrokeColor(HexColor('#64706B'))
    c.setLineWidth(.5)
    c.setDash(3, 2)
    c.rect(x, y, w, h, fill=0, stroke=1)
    c.setDash(1, 3)
    c.setStrokeColor(HexColor('#A5ADA8'))
    if axis == 'vertical':
        c.line(x+w/2, y, x+w/2, y+h)
    else:
        c.line(x, y+h/2, x+w, y+h/2)
    c.restoreState()


def piece(c, d, x, y, code):
    w, h = d['w'], d['h']
    if d['fold'] == 'vertical':
        face(c, d, x, y, 'front', code)
        face(c, d, x+w, y, 'back', code)
        cut_and_fold(c, x, y, 2*w, h, 'vertical')
    else:
        face(c, d, x, y, 'front', code)
        c.saveState()
        c.translate(x+w, y+2*h)
        c.rotate(180)
        face(c, d, 0, 0, 'back', code)
        c.restoreState()
        cut_and_fold(c, x, y, w, 2*h, 'horizontal')


def printable():
    target = OUT/'propuestas-cupones-doblables-carta.pdf'
    c = canvas.Canvas(str(target), pagesize=letter)
    c.setTitle('Tres propuestas de cupones doblables - Carta - Muestras sin valor')
    c.setAuthor('Cuponera')
    serial = 0
    for d in DESIGNS:
        text(c, f'{d["number"]} / {d["name"].upper()} · {d["count"]} CUPONES POR HOJA',
             13*mm, 272*mm, 7, True)
        text(c, 'CARTA · UNA SOLA CARA · ESCALA 100 %', 125*mm, 272*mm, 6.5, color=MUTED)
        rows = 3 if d['count'] == 3 else 2
        cols = 2 if d['count'] == 4 else 1
        ph = d['h']*(2 if d['fold'] == 'horizontal' else 1)
        pw = d['w']*(2 if d['fold'] == 'vertical' else 1)
        gap = 5*mm if rows == 3 else 8*mm
        left = (letter[0]-(pw*cols+(6*mm if cols == 2 else 0)))/2
        bottom = (letter[1]-(ph*rows+gap*(rows-1)))/2
        for row in range(rows):
            for col in range(cols):
                serial += 1
                piece(c, d, left+col*(pw+6*mm), bottom+(rows-1-row)*(ph+gap),
                      f'000000{serial:06d}')
        text(c, 'Recorta el contorno. Dobla hacia atrás por el centro; deja las caras impresas hacia fuera.',
             13*mm, 7.8*mm, 6.5, color=MUTED)
        c.showPage()
    c.save()
    print(target)


def comparison():
    target = TMP/'propuestas-cupones-doblables-vistas.pdf'
    width, height = 1500, 920
    c = canvas.Canvas(str(target), pagesize=(width, height))
    rect(c, 0, 0, width, height, HexColor('#F4F3EF'))
    text(c, 'Un cupón. Dos caras.', 42, 861, 32, True)
    text(c, 'Tres propuestas para recortar de una hoja Carta y doblar por la mitad.',
         43, 832, 13, color=MUTED)
    text(c, 'Impresión por un solo lado · Información actual · Sin zona horaria en la vigencia',
         43, 808, 11, color=MUTED)
    for index, d in enumerate(DESIGNS):
        x, y, w, h = 34+index*492, 66, 474, 707
        rect(c, x, y, w, h, white)
        text(c, d['number'], x+22, y+h-38, 12, True, d['accent'])
        text(c, d['name'], x+53, y+h-39, 22, True, d['accent'])
        text(c, f'{d["count"]} por hoja', x+22, y+h-67, 13, True)
        text(c, d['note'], x+22, y+h-88, 10, color=MUTED)
        # Same front/back geometry as the printable piece, both facing the reader.
        scale = min(1.15, 195/d['w'])
        fw, fh = d['w']*scale, d['h']*scale
        start = x+(w-(fw*2+20))/2
        top = y+h-138
        for n, side in enumerate(['front', 'back']):
            px, py = start+n*(fw+20), top-fh
            text(c, 'FRENTE' if n == 0 else 'REVERSO', px, top+12, 8, True, MUTED)
            rect(c, px+3, py-4, fw, fh, Color(0, 0, 0, alpha=.09))
            c.saveState()
            c.translate(px, py)
            c.scale(scale, scale)
            face(c, d, 0, 0, side, '000000000001')
            c.setStrokeColor(HexColor('#CCD2CD'))
            c.setLineWidth(.5)
            c.rect(0, 0, d['w'], d['h'], stroke=1, fill=0)
            c.restoreState()
        text(c, f'Abierto: {d["opened"]}', x+22, y+164, 11, True)
        text(c, f'Doblado: {d["closed"]}', x+22, y+143, 11)
        text(c, f'Doblez {d["fold"]} por el centro.', x+22, y+121, 10, color=MUTED)
        # Open flat piece diagram: illustrates the change in back orientation.
        dx, dy = x+22, y+33
        dw, dh = (150, 55) if d['fold'] == 'vertical' else (60, 80)
        rect(c, dx, dy, dw, dh, d['tint'])
        cut_and_fold(c, dx, dy, dw, dh, d['fold'])
        if d['fold'] == 'vertical':
            text(c, 'Frente', dx+11, dy+24, 8, True)
            text(c, 'Reverso', dx+86, dy+24, 8, True)
        else:
            text(c, 'Frente', dx+8, dy+15, 8, True)
            c.saveState()
            c.translate(dx+dw, dy+dh)
            c.rotate(180)
            text(c, 'Reverso', 5, 16, 8, True)
            c.restoreState()
        text(c, 'Así se imprime', dx+dw+18, dy+30, 9, True, MUTED)
        text(c, 'y se recorta.', dx+dw+18, dy+15, 9, color=MUTED)
    text(c, 'Propuestas con datos ficticios. Los tres diseños conservan negocio, beneficio, condiciones, vigencia, distribuidor y Code 128.',
         43, 31, 10, color=MUTED)
    c.save()
    print(target)


if __name__ == '__main__':
    printable()
    comparison()
