"""Verify only the non-redeemable artifacts from coupon_pdf_fixture.dart.
uv run --with pillow --with zxing-cpp --with pymupdf python tool/verify_coupon_pdf.py
"""
from pathlib import Path
import re
import pymupdf
from PIL import Image
import zxingcpp

for paper, dimensions in [('letter',(612,792)),('a4',(595.276,841.89))]:
    path=Path('output/pdf')/f'cupones-muestra-{paper}.pdf'
    doc=pymupdf.open(path)
    assert len(doc)==4
    seen=[]
    counts=[]
    for page in doc:
        assert abs(page.rect.width-dimensions[0])<.1 and abs(page.rect.height-dimensions[1])<.1
        text=page.get_text()
        count=text.count('NEGOCIO DE EJEMPLO')
        assert text.count('Dirección registrada del negocio')==count
        assert text.count('Horario registrado del negocio')==count
        assert text.count('Teléfono registrado del negocio')==count
        assert text.count('EJEMPLO · NO CANJEABLE')==count, 'A coupon was split or clipped'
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
    print(f'{paper}: {len(doc)} pages; complete coupons/page={counts}; 7/7 unique Code 128 codes decoded; text inside margins')
