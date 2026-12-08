"""Verify only the non-redeemable artifacts from coupon_pdf_fixture.dart.
uv run --with pillow --with zxing-cpp --with pymupdf python tool/verify_coupon_pdf.py
"""
from pathlib import Path
import re
import pymupdf
from PIL import Image
import zxingcpp

for variant, capacity in [('',2),('taqueria-',4),('taqueria-v1-',3),('classic-',2),('contemporary-',2)]:
  for paper, dimensions in [('letter',(612,792)),('a4',(595.276,841.89))]:
    path=Path('output/pdf')/f'cupones-muestra-{variant}{paper}.pdf'
    doc=pymupdf.open(path)
    assert len(doc)==(7+capacity-1)//capacity
    seen=[]
    counts=[]
    for page in doc:
        assert abs(page.rect.width-dimensions[0])<.1 and abs(page.rect.height-dimensions[1])<.1
        text=page.get_text()
        count=text.count('NEGOCIO DE EJEMPLO')
        assert text.count('Dirección registrada del negocio')==count
        assert text.count('Horario registrado del negocio')==count
        assert text.count('Teléfono registrado del negocio')==count
        sample='MUESTRA SIN VALOR · NO CANJEABLE' if variant else 'EJEMPLO · NO CANJEABLE'
        assert text.count(sample)==count*(2 if variant else 1), 'A coupon was split or clipped'
        assert 'America/Mexico_City' not in text
        assert text.count('(inclusive)')==count
        assert text.count('Un solo uso. Las copias son el mismo cupón.')==count if variant else True
        for word in page.get_text('words'):
            x0,y0,x1,y1=word[:4]
            assert x0>=33 and x1<=page.rect.width-33 and y0>=33 and y1<=page.rect.height-33, 'Text escaped 12 mm margins'
        pix=page.get_pixmap(matrix=pymupdf.Matrix(300/72,300/72),alpha=False)
        bitmap=Image.frombytes('RGB',(pix.width,pix.height),pix.samples)
        codes=zxingcpp.read_barcodes(bitmap)
        assert len(codes)==count, f'Expected {count} barcodes, decoded {len(codes)}'
        for code in codes:
            assert code.format==zxingcpp.BarcodeFormat.Code128
            assert re.fullmatch(r'000000[0-9]{6}',code.text), 'Evidence must contain only non-redeemable codes'
            seen.append(code.text)
        counts.append(count)
    assert len(seen)==7 and len(set(seen))==7
    assert counts==([capacity]*(7//capacity)+([7%capacity] if 7%capacity else []))
    print(f'{variant}{paper}: {len(doc)} pages; complete coupons/page={counts}; 7/7 unique Code 128 codes decoded; text inside margins')
