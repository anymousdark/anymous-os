// Anymous - move os botoes das janelas dos apps Cutefish para a direita.
//
// Os apps do Cutefish desenham a propria barra de titulo com o toolkit, que
// coloca os botoes fixos a esquerda. Recompilar o toolkit exigiria compilar o
// Skia inteiro (inviavel nesta maquina), por isso esta biblioteca pequena
// substitui apenas WindowHeader::layout() em tempo de carregamento: deixa o
// layout original correr e, no fim, desloca o conjunto de botoes para a
// direita e ordena-os como no GTK (minimizar, maximizar, fechar).
//
// A funcao e exportada com um alias de assembléia em vez de ser definida como
// metodo C++: definir o metodo faria o compilador emitir a vtable e a typeinfo
// da classe, deixando simbolos do toolkit pendentes. Assim a biblioteca nao
// tem nenhuma referencia pendente ao toolkit e pode ser pre-carregada em
// qualquer programa sem risco.

#include <dlfcn.h>

#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <string>
#include <vector>

// Le os membros privados do cabecalho original para reutilizar o tamanho, o
// espacamento e a margem que o proprio toolkit ja calculou.
#define private public
#include "ui/header_button.h"
#include "ui/window_header.h"
#undef private

namespace cutefish::ui {
namespace {

using LayoutFn = void (*)(WindowHeader*);
using SetGeometryFn = void (*)(View*, const RectF&);

// Resolvidos por dlsym para nao deixar simbolos do toolkit pendentes.
LayoutFn originalLayout()
{
    static LayoutFn fn = reinterpret_cast<LayoutFn>(
            dlsym(RTLD_NEXT, "_ZN8cutefish2ui12WindowHeader6layoutEv"));
    return fn;
}

SetGeometryFn setGeometryFn()
{
    static SetGeometryFn fn = reinterpret_cast<SetGeometryFn>(
            dlsym(RTLD_NEXT, "_ZN8cutefish2ui4View11setGeometryERKNS0_5RectFE"));
    return fn;
}

} // namespace

// Corpo do WindowHeader::layout() substituto. Recebe o this como primeiro
// argumento, como o metodo original.
extern "C" __attribute__((visibility("default"))) void anymous_window_header_layout(WindowHeader* self)
{
    LayoutFn original = originalLayout();
    SetGeometryFn setGeometry = setGeometryFn();
    if (!original || !setGeometry)
        return;

    original(self);

    if (!self->m_zone || self->geometry().width <= 0)
        return;
    const RectF zone = self->m_zone->geometry();
    if (zone.width <= 0 || zone.height <= 0)
        return;

    const double size = zone.height;
    const double row = zone.width;

    // Ordem final: minimizar, maximizar, fechar.
    std::vector<HeaderButton*> controls;
    for (HeaderButton* button : {self->m_minimize, self->m_maximize, self->m_close}) {
        if (button && button->isVisible())
            controls.push_back(button);
    }
    if (controls.empty())
        return;

    // Espacamento calculado pelo layout original: distancia entre os dois
    // primeiros botoes visiveis menos o tamanho do botao.
    double spacing = window_controls::kSpacing;
    if (controls.size() >= 2) {
        const double first = controls[0]->geometry().x;
        const double second = controls[1]->geometry().x;
        const double gap = second - first - size;
        if (gap >= 0)
            spacing = gap;
    }

    // Margem direita igual a margem esquerda que o toolkit usou.
    double margin = zone.x;
    if (self->m_closeOnly)
        margin = window_controls::kDialogCloseInset;

    const double x = std::max(0.0, self->geometry().width - row - margin);
    // Mover sem redimensionar: assim o toolkit nao volta a pedir layout.
    setGeometry(self->m_zone, {x, zone.y, row, size});

    double offset = 0;
    for (HeaderButton* button : controls) {
        setGeometry(button, {offset, button->geometry().y, size, size});
        offset += size + spacing;
    }

    if (std::getenv("ANYMOUS_RIGHT_DEBUG")) {
        std::fprintf(stderr, "anymous-right: largura=%.1f zona x=%.1f largura=%.1f tamanho=%.1f espaco=%.1f",
                     self->geometry().width, x, row, size, spacing);
        for (HeaderButton* button : controls)
            std::fprintf(stderr, " %s@%.1f", button->artwork().c_str(), button->geometry().x);
        if (self->m_content) {
            const RectF content = self->m_content->geometry();
            std::fprintf(stderr, " | conteudo x=%.1f largura=%.1f", content.x, content.width);
        }
        std::fprintf(stderr, "\n");
    }
}

} // namespace cutefish::ui

// O vtable do toolkit aponta para o simbolo C++ abaixo; o alias faz apontar
// para a nossa funcao, sem que o compilador emita vtable/typeinfo proprios.
asm(".globl _ZN8cutefish2ui12WindowHeader6layoutEv\n"
    ".set _ZN8cutefish2ui12WindowHeader6layoutEv, anymous_window_header_layout\n"
    ".type _ZN8cutefish2ui12WindowHeader6layoutEv, @function\n");
