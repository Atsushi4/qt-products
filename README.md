# Qt Products

Qt 6.10 から入った `QRangeModel` と、QML の `SortFilterProxyModel` を使うサンプルです。Qt を使っている製品 16 件を一覧にして、名前で検索したり、分野で絞り込んだり、名前順と Qt の新しい順で並べ替えたりできます。

- C++ では、構造体の `std::vector` を `QRangeModel` に渡すだけで、QML のリストのモデルになります。モデルのクラスは書いていません
- QML では、`SortFilterProxyModel` に、フィルタとソータを並べて書いています
- 行のチェックボックスを押すと、C++ の `std::vector` の要素が書き換わります。アプリを閉じると、チェックした製品の名前をターミナルに表示します

## 必要なもの

- Qt 6.12 以降（Qt Quick と Qt Quick Controls）。`RegExpFilter` が 6.12 で入ったためです
- CMake 3.22 以降、Ninja、C++ コンパイラ

## ビルドと起動

```sh
cmake -S . -B build -G Ninja -DCMAKE_PREFIX_PATH=$HOME/Qt/6.12.1/gcc_64
cmake --build build
./build/products
```

## ファイル

| ファイル | 役割 |
|---|---|
| `product.h` | 製品 1 件を表す構造体 `Product`。`QRangeModel::RowOptions` で、プロパティをそれぞれロールにする |
| `main.cpp` | 製品の一覧を `QRangeModel` にして、QML に渡す |
| `Main.qml` | `SortFilterProxyModel` で絞り込みと並べ替えをして、`ListView` に出す |

## 注意

- `SortFilterProxyModel` とそのフィルタ、ソータは、Qt 6.12 では Technology Preview です。今後の Qt で API が変わることがあります
- 「Qt の新しい順」は、`StringSorter` の `numericMode` で、6.9 より 6.12 を新しいと判定させています。ロケールが C（`LANG=C` や `C.UTF-8`）の環境では `numericMode` が効かず、文字列の順（6.9.3 が 6.12.1 より前）になります。日本語や英語のロケールで起動してください
- 製品の Qt のバージョンは、2026 年 12 月 15 日に各製品の配布物を見て確かめたものです
