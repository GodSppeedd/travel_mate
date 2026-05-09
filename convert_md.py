import markdown
from bs4 import BeautifulSoup
from docx import Document
from docx.shared import Pt, RGBColor
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml.ns import qn
import sys

def apply_font_settings(run, size, bold=False):
    run.font.name = 'Times New Roman'
    # For fonts to render properly sometimes we need to set EastAsia too
    run._element.rPr.rFonts.set(qn('w:eastAsia'), 'Times New Roman')
    run.font.size = Pt(size)
    run.font.color.rgb = RGBColor(0, 0, 0)
    run.bold = bold

def process_md_to_docx(md_path, docx_path):
    print(f"Reading {md_path}...")
    try:
        with open(md_path, 'r', encoding='utf-8') as f:
            md_text = f.read()
    except Exception as e:
        print(f"Error reading {md_path}: {e}")
        return

    html_content = markdown.markdown(md_text)
    soup = BeautifulSoup(html_content, 'html.parser')

    doc = Document()
    
    # Configure default paragraph format
    style = doc.styles['Normal']
    font = style.font
    font.name = 'Times New Roman'
    font.size = Pt(12)
    font.color.rgb = RGBColor(0, 0, 0)
    
    # Add items to doc
    for element in soup.contents:
        if element.name == 'h1':
            p = doc.add_paragraph()
            p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
            run = p.add_run(element.get_text())
            apply_font_settings(run, 16, bold=True)
        elif element.name in ['h2', 'h3', 'h4', 'h5', 'h6']:
            p = doc.add_paragraph()
            p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
            run = p.add_run(element.get_text())
            apply_font_settings(run, 14, bold=True)
        elif element.name == 'p':
            p = doc.add_paragraph()
            p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
            run = p.add_run(element.get_text())
            apply_font_settings(run, 12)
        elif element.name == 'ul':
            for li in element.find_all('li', recursive=False):
                p = doc.add_paragraph(style='List Bullet')
                p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
                run = p.add_run(li.get_text())
                apply_font_settings(run, 12)
        elif element.name == 'ol':
            for li in element.find_all('li', recursive=False):
                p = doc.add_paragraph(style='List Number')
                p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
                run = p.add_run(li.get_text())
                apply_font_settings(run, 12)
        elif element.name is None:
            text = str(element).strip()
            if text:
                p = doc.add_paragraph()
                p.paragraph_format.alignment = WD_ALIGN_PARAGRAPH.JUSTIFY
                run = p.add_run(text)
                apply_font_settings(run, 12)

    try:
        doc.save(docx_path)
        print(f"Successfully converted {md_path} to {docx_path}")
    except Exception as e:
        print(f"Error saving {docx_path}: {e}")

if __name__ == "__main__":
    process_md_to_docx('new_file.md', 'new_file.docx')
    process_md_to_docx('README.md', 'README.docx')
