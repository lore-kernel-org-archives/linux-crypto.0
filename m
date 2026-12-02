Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206054;
	b=g9XmWKk7J0X/AnQsIxItP1MpKKaUPlptbmeD0SNQNSmI/+pYNpsPDjV9KQ9QPcYqMzhy
	 7KQhuZgYpktmydJeLLPlnNdx4oURAEGDsF45TPN9AgDg7OCvRoVDdijS9g2bvJyxggVuH
	 2AlYtgu38+DxZImLpFiU5lgz1OOqqXZk7TOzZdMPpT0rXFPzCJUoV1/0poJsEMoYG6pc9
	 2hgwtPEa5kI08OcNucTVSZF0Bkomp1+IwImAMsT7z5DSzfwndHBjNsHzAT94iJjUQ89/m
	 r5lCXt3og4MtFLm1N69V3D9q+sFkcbuHywCFxdeDGOe+G1uJ8eRK/HVEsh2iggk5kzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
	b=NmQNNz5wBvmSDe1x3tOymyhHvjhKHOh9bBTd6/VrjAoIfTSdMp3kxbRkw/S72tD6tCei
	 Q+Ki9zmt02jHC+ycYbD1m4EuuK7aooQwrUa5Q8YNwqXD2At6H6oKEIK0rRcaFHuGtVuSm
	 mTqeBVf5xrRzSUVENFek6UDzFMeoepYqjVSxtL5UpB6u6OxXOMmh4md6MfCB8ZdErrWd4
	 9mAY9DOyL0ofckDjgJtRPllplgxcVVIYVpwZNmsy4eEcjxyRG2JfbDXBez7rteaZeXK37
	 EFkebl9W2cbQkNdtlHjjzYdZA5au2/otDAgDNOBTfaHPHOKrxAvDjHPGDxfCKyIor2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CD8606A6A8
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CD8606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4f9mAAM
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1531621f8f.1
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206053; x=1796810853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=P4f9mAAMgKgHK1bwzg4vciRxRf9thJIOsOXZUu3K3c+LG/XjCXltzh9bXokJg5mDU+
         DdnHYQPV+Ixz7Hm58YzK1QjafXbfCyKiw4nKBeQtPznj/gj2gyefjOf0Orn1viFPxbxe
         kQhlilHUF938BVwxcUe+H0lmiuO2/8gLitDr7kooAce3xmRU/0anTwvkE9Bpy1mYui1K
         TSXl6MIvpiVyNzyMgXh67O0aXQr3kZD2heBRAszkZ8WyZ3VK7t9Q2jHnhp435fSO+yOS
         uohQGktJKO/UxTw1INcNYnTtwS/vrKQH3YMUWIw/Nvi0pXxtVeWNFYeQt/jG9Crd9y0t
         xeEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206053; x=1796810853;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8VDxRfMZCaPn7h3rXa4xolD5lLAcRsQTPWmIK3Fn1SE=;
        b=u5bLGjBD5u12zqU3K/SQDwNrnSTUh746cN84x5QYoSwPdT8KOO1oGmQuu81i2lfxIq
         JPgAqnYK5sDFaIhIddwYVyx+7V3B4H9RJaMHaeRS+qtZTQRUF5L1k8CrPAwneFP4GtLq
         ldxdRWo08rjRxxY5tHt/4L82Xd8CF/MNUxNUQp/vsoKFJKc4YvMUu3duv/xlO4h+nkTZ
         uqz6tAilvAkGBkRrcQzVNWdKwwXs4qAhWIa8oElF9/fndCzCihNgxoBkMHuTNU4njZLZ
         zWnTpzgzE4kMLEAFfUoyDIgDNedKl1WjMsLsDV75t8ztI0zdMISkWN2kq7w4/KfUD47T
         DqGw==
X-Gm-Message-State: APuU4Z8XPpMmloZCk+jHUMD2MNYQObGMt2Sgeq3C+ciRTopvKSu3FHBV
	p1xQdCGx+oM4MCyzBwmB/kvKB9eY0FGqGAgOX4iT8Fau06UmRVISL7Li
X-Gm-Gg: AZFdTZdNcQq4S03nkWImbEZ/I6FAzDS4njABX1xVhitPQEpsaoayCG6tn+FehC7AONJ
	UzcAFadwgbwWulQV8jWkDzTeUJUe3YQ8Q5+F24sK1CebVogzu7Uy4Da8UFTci+5mA+xorjDl0hD
	CM5sNTBOUcuz43c4Kc7RiQzealzGCGsotcZztvFyo79AozXb48vVy9TWisP/yKaDc66A1Neivdx
	7Yo8h3J0ieBI81d1miKauFeHwN5NEukCwxiARMG3yBKilUhL+y5p0JFu/3aSqrshviFyopShXxR
	KLHQr7cR/FEyvsnjhpxqG1S05/hDKeNr7T/muJfVdlOXtbzoRg8t8WiR6AnBgl20nJuWoPPEW+B
	Ynp+imBAOWBGE2fuKZGD5f4FnMcY/DlFgBnQ4emCtzTYPgsA18MaaJv/FSPcIH48OIjk6XmpaOP
	gfPDD4F5csAacbRVd2BP4tm1q79swwCQzMwiRm1KmRe9jbfcnzokWJo6jUQT+5JjLFu5VIscJCS
	0odksgOwzCSwsjZZEvp+DtHgIMbf47HcMN53v9UseTLggOBDRmpWta5ByXfYyWv+LBHBnjO3Iiy
	yHb3B17/+VvC/KQ2nYv4JxNEkpidp3W0EmhknSPZZuXKvg==
X-Received: by 2002:a05:6000:4812:b0:491:a219:8506 with SMTP id ffacd0b85a97d-4abb55183dbmr75612140f8f.48.1796206052514;
        Wed, 02 Dec 2026 02:07:32 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:30 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 05/35] crypto: amlogic - Remove clock input
Date: Wed,  2 Dec 2026 11:06:44 +0100
Message-ID: <20261202100714.115460-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Amlogic crypto IP, which uses DMA crypto engine,
doesn't take a clock input.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 --------
 drivers/crypto/amlogic/amlogic-gxl.h      | 2 --
 2 files changed, 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 24ef7d5a5607..37224d75edfb 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,7 +9,6 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
-#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -267,13 +266,6 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
-	mc->busclk = devm_clk_get_enabled(&pdev->dev, "blkmv");
-	if (IS_ERR(mc->busclk)) {
-		err = PTR_ERR(mc->busclk);
-		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
-		return err;
-	}
-
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e0bc5c39bf2c..5149dc6e9f60 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -91,7 +91,6 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
- * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -101,7 +100,6 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
-	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

