#pragma once

#include <QObject>
#include <QRangeModel>
#include <QString>

struct Product
{
    Q_GADGET
    Q_PROPERTY(QString name MEMBER name)
    Q_PROPERTY(QString category MEMBER category)
    Q_PROPERTY(QString qtVersion MEMBER qtVersion)
    Q_PROPERTY(bool installed MEMBER installed)

public:
    QString name;
    QString category;
    QString qtVersion;
    bool installed = false;
};

template <>
struct QRangeModel::RowOptions<Product>
{
    static constexpr auto rowCategory = QRangeModel::RowCategory::MultiRoleItem;
};
