.class public Lde/hitzler/merkwerk/MerkWidget;
.super Landroid/appwidget/AppWidgetProvider;
.source "MerkWidget.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/appwidget/AppWidgetProvider;-><init>()V

    return-void
.end method

.method private static build(Landroid/content/Context;Landroid/os/Bundle;)Landroid/widget/RemoteViews;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/16 v2, 0xfa

    if-nez v1, :cond_0

    goto :goto_0

    .line 42
    :cond_0
    const-string v3, "appWidgetMinWidth"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 43
    :goto_0
    invoke-static {v0}, Lde/hitzler/merkwerk/Store;->state(Landroid/content/Context;)Lorg/json/JSONObject;

    move-result-object v1

    .line 44
    invoke-static {v1}, Lde/hitzler/merkwerk/Core;->sorted(Lorg/json/JSONObject;)Ljava/util/List;

    move-result-object v3

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 47
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v8, 0x0

    :cond_1
    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "done"

    if-eqz v9, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 48
    :cond_2
    new-instance v6, Landroid/widget/RemoteViews;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    const/high16 v11, 0x7f040000

    invoke-direct {v6, v9, v11}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 49
    invoke-static {v0}, Lde/hitzler/merkwerk/MainActivity;->version(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v9

    const v11, 0x7f03000c

    invoke-virtual {v6, v11, v9}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 50
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " offen"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const v9, 0x7f030002

    invoke-virtual {v6, v9, v8}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const/16 v8, 0xaa

    if-ge v2, v8, :cond_3

    const/16 v2, 0x8

    goto :goto_2

    :cond_3
    const/4 v2, 0x0

    .line 51
    :goto_2
    invoke-virtual {v6, v11, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    const-wide/16 v11, 0x0

    .line 52
    invoke-static {v0, v11, v12}, Lde/hitzler/merkwerk/Alarms;->openApp(Landroid/content/Context;J)Landroid/app/PendingIntent;

    move-result-object v2

    const v8, 0x7f030004

    invoke-virtual {v6, v8, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 53
    const-string v2, "mic"

    invoke-static {v0, v2}, Lde/hitzler/merkwerk/MerkWidget;->quick(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    const v8, 0x7f030007

    invoke-virtual {v6, v8, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v2, 0x7f030009

    .line 54
    const-string v8, "plus"

    invoke-static {v0, v8}, Lde/hitzler/merkwerk/MerkWidget;->quick(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v11

    invoke-virtual {v6, v2, v11}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 55
    invoke-static {v0, v8}, Lde/hitzler/merkwerk/MerkWidget;->quick(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object v2

    const v8, 0x7f030003

    invoke-virtual {v6, v8, v2}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 56
    new-instance v2, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    invoke-direct {v2}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;-><init>()V

    const/4 v11, 0x1

    invoke-virtual {v2, v11}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->setHasStableIds(Z)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->setViewTypeCount(I)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    move-result-object v2

    .line 57
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v12, 0x0

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_19

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lorg/json/JSONObject;

    add-int/2addr v12, v11

    const/16 v14, 0x3c

    if-le v12, v14, :cond_4

    goto/16 :goto_12

    .line 59
    :cond_4
    const-string v14, "id"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    .line 60
    invoke-virtual {v13, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v16

    if-nez v16, :cond_5

    invoke-static {v13, v4, v5}, Lde/hitzler/merkwerk/Core;->due(Lorg/json/JSONObject;J)Z

    move-result v17

    if-eqz v17, :cond_5

    move/from16 v17, v11

    goto :goto_4

    :cond_5
    const/16 v17, 0x0

    .line 61
    :goto_4
    const-string v9, "topic"

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v1, v11}, Lde/hitzler/merkwerk/Core;->category(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 62
    const-string v8, "color"

    if-eqz v11, :cond_6

    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v3

    const-string v3, "#[0-9a-fA-F]{6}"

    invoke-virtual {v7, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/4 v3, 0x1

    goto :goto_5

    :cond_6
    move-object/from16 v18, v3

    :cond_7
    const/4 v3, 0x0

    :goto_5
    if-nez v3, :cond_8

    .line 63
    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move/from16 v19, v3

    const-string v3, "ki"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/4 v3, 0x1

    goto :goto_6

    :cond_8
    move/from16 v19, v3

    :cond_9
    const/4 v3, 0x0

    .line 64
    :goto_6
    new-instance v7, Landroid/widget/RemoteViews;

    move/from16 v20, v3

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    move-wide/from16 v21, v4

    const v4, 0x7f040001

    invoke-direct {v7, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 65
    const-string v3, "apps"

    if-eqz v20, :cond_a

    const v4, 0x7f02000d

    goto :goto_7

    :cond_a
    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    const v4, 0x7f02000c

    goto :goto_7

    :cond_b
    const v4, 0x7f02000e

    :goto_7
    const v5, 0x7f03000b

    move-object/from16 v23, v10

    const-string v10, "setBackgroundResource"

    invoke-virtual {v7, v5, v10, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 66
    const-string v4, "setBackgroundTintList"

    if-eqz v19, :cond_c

    invoke-virtual {v11, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    invoke-virtual {v7, v5, v4, v3}, Landroid/widget/RemoteViews;->setColorStateList(ILjava/lang/String;Landroid/content/res/ColorStateList;)V

    goto :goto_9

    :cond_c
    if-eqz v20, :cond_d

    const/high16 v3, 0x7f010000

    goto :goto_8

    .line 67
    :cond_d
    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const v3, 0x7f010001

    goto :goto_8

    :cond_e
    const v3, 0x7f01000a

    :goto_8
    invoke-virtual {v7, v5, v4, v3}, Landroid/widget/RemoteViews;->setColorStateList(ILjava/lang/String;I)V

    :goto_9
    if-eqz v16, :cond_10

    if-eqz v20, :cond_f

    const v3, 0x7f020001

    goto :goto_a

    :cond_f
    const/high16 v3, 0x7f020000

    goto :goto_a

    :cond_10
    if-eqz v20, :cond_11

    const v3, 0x7f02000b

    goto :goto_a

    :cond_11
    const v3, 0x7f02000a

    .line 68
    :goto_a
    invoke-virtual {v7, v5, v3}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 69
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v16, :cond_12

    const-string v4, "Wieder \u00f6ffnen: "

    goto :goto_b

    :cond_12
    const-string v4, "Erledigt: "

    :goto_b
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "text"

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v5, v3}, Landroid/widget/RemoteViews;->setContentDescription(ILjava/lang/CharSequence;)V

    .line 70
    new-instance v3, Landroid/text/SpannableString;

    invoke-virtual {v13, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    if-eqz v16, :cond_13

    .line 71
    new-instance v4, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v4}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v8

    const/16 v9, 0x21

    const/4 v10, 0x0

    invoke-virtual {v3, v4, v10, v8, v9}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_c

    :cond_13
    const/4 v10, 0x0

    :goto_c
    const v4, 0x7f03000a

    .line 72
    invoke-virtual {v7, v4, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 73
    invoke-static {v13}, Lde/hitzler/merkwerk/Core;->when(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v3

    .line 74
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "flag"

    invoke-virtual {v13, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    const-string v9, ""

    if-eqz v8, :cond_14

    const-string v8, "Wichtig \u00b7 "

    goto :goto_d

    :cond_14
    move-object v8, v9

    :goto_d
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v17, :cond_15

    const-string v8, "F\u00e4llig \u00b7 "

    goto :goto_e

    :cond_15
    move-object v8, v9

    :goto_e
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1, v13}, Lde/hitzler/merkwerk/Core;->topic(Lorg/json/JSONObject;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_16

    goto :goto_f

    :cond_16
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_f
    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f030006

    invoke-virtual {v7, v4, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    if-eqz v17, :cond_17

    const v3, 0x7f010006

    goto :goto_10

    :cond_17
    const v3, 0x7f010009

    .line 75
    :goto_10
    const-string v8, "setTextColor"

    invoke-virtual {v7, v4, v8, v3}, Landroid/widget/RemoteViews;->setColorStateList(ILjava/lang/String;I)V

    if-eqz v16, :cond_18

    move v3, v10

    goto :goto_11

    :cond_18
    const/16 v3, 0x8

    :goto_11
    const/high16 v4, 0x7f030000

    .line 76
    invoke-virtual {v7, v4, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 77
    const-string v3, "toggle"

    invoke-static {v3, v14, v15}, Lde/hitzler/merkwerk/MerkWidget;->fill(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v7, v5, v3}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    .line 78
    const-string v3, "ack"

    invoke-static {v3, v14, v15}, Lde/hitzler/merkwerk/MerkWidget;->fill(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v7, v4, v3}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    .line 79
    const-string v3, "open"

    invoke-static {v3, v14, v15}, Lde/hitzler/merkwerk/MerkWidget;->fill(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object v3

    const v4, 0x7f030001

    invoke-virtual {v7, v4, v3}, Landroid/widget/RemoteViews;->setOnClickFillInIntent(ILandroid/content/Intent;)V

    .line 80
    invoke-virtual {v2, v14, v15, v7}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->addItem(JLandroid/widget/RemoteViews;)Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;

    move-object/from16 v3, v18

    move-wide/from16 v4, v21

    move-object/from16 v10, v23

    const v8, 0x7f030003

    const/4 v11, 0x1

    goto/16 :goto_3

    .line 82
    :cond_19
    :goto_12
    invoke-virtual {v2}, Landroid/widget/RemoteViews$RemoteCollectionItems$Builder;->build()Landroid/widget/RemoteViews$RemoteCollectionItems;

    move-result-object v1

    const v2, 0x7f030005

    invoke-virtual {v6, v2, v1}, Landroid/widget/RemoteViews;->setRemoteAdapter(ILandroid/widget/RemoteViews$RemoteCollectionItems;)V

    const v1, 0x7f030003

    .line 83
    invoke-virtual {v6, v2, v1}, Landroid/widget/RemoteViews;->setEmptyView(II)V

    .line 84
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lde/hitzler/merkwerk/Tap;

    invoke-direct {v1, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v3, 0x10010000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const/4 v3, 0x7

    const/high16 v4, 0xa000000

    .line 85
    invoke-static {v0, v3, v1, v4}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v6, v2, v0}, Landroid/widget/RemoteViews;->setPendingIntentTemplate(ILandroid/app/PendingIntent;)V

    return-object v6
.end method

.method private static fill(Ljava/lang/String;J)Landroid/content/Intent;
    .locals 2

    .line 39
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "what"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    const-string v0, "id"

    invoke-virtual {p0, v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static ids(Landroid/content/Context;)[I
    .locals 3

    .line 30
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    new-instance v1, Landroid/content/ComponentName;

    const-class v2, Lde/hitzler/merkwerk/MerkWidget;

    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetIds(Landroid/content/ComponentName;)[I

    move-result-object p0

    return-object p0
.end method

.method private static quick(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 3

    .line 36
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lde/hitzler/merkwerk/Quick;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "merkwerk:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    move-result-object p1

    const v0, 0x10008000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    const/high16 v1, 0xc000000

    .line 37
    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static refresh(Landroid/content/Context;)V
    .locals 6

    .line 32
    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    .line 33
    invoke-static {p0}, Lde/hitzler/merkwerk/MerkWidget;->ids(Landroid/content/Context;)[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    invoke-virtual {v0, v4}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v5

    invoke-static {p0, v5}, Lde/hitzler/merkwerk/MerkWidget;->build(Landroid/content/Context;Landroid/os/Bundle;)Landroid/widget/RemoteViews;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public onAppWidgetOptionsChanged(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;ILandroid/os/Bundle;)V
    .locals 0

    .line 28
    invoke-static {p1, p4}, Lde/hitzler/merkwerk/MerkWidget;->build(Landroid/content/Context;Landroid/os/Bundle;)Landroid/widget/RemoteViews;

    move-result-object p0

    invoke-virtual {p2, p3, p0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    return-void
.end method

.method public onUpdate(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;[I)V
    .locals 3

    .line 25
    array-length p0, p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_0

    aget v1, p3, v0

    invoke-virtual {p2, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetOptions(I)Landroid/os/Bundle;

    move-result-object v2

    invoke-static {p1, v2}, Lde/hitzler/merkwerk/MerkWidget;->build(Landroid/content/Context;Landroid/os/Bundle;)Landroid/widget/RemoteViews;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const-wide/16 p2, 0xc8

    .line 26
    invoke-static {p1, p2, p3}, Lde/hitzler/merkwerk/Store;->syncSoon(Landroid/content/Context;J)V

    return-void
.end method
