Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206272;
	b=X5hPf5MAIh2R6HkTWjri3TOtowTqj1h1ve/YmUSbCWo1ErMoGKLMuukwtyn0XisJhU7t
	 KHJzYiTUKCrzsuW+2DsDuNRdv7FD4NW9oxJl+FhdtxzzNh2xppOPDZncEurkikolBlFSv
	 Aspx4UJ/Sa8H0rlx9t016tYfM+v3cRO34N9EDzBlxEoTUAvdcZIZDGeKgI25MSYJIJkff
	 quq0l5DgQsvHwD6+AYPyXOj2D6dHDRtHyeuegK35lrafQavsUXsUmhgOZ8PMT0VeUABqd
	 EeMZmbE4u+wHwdnhGgcqfYMrN259AQTVzTYQqWdGm8pFOkq8BKYDFTG0cftaifHA4EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
	b=SK7arkp2DXNzp0yDPZ4l8b22LYKR2vvIJcceaCVi8qOEJUq81pkLAUjj+D+AgY8aeFot
	 HpZJyqpd66HI0Vu3A5uAa4GBxfsF2stOCM6ZRJQwgwP5UuBkoykegteHYvYBlyFXoWwh4
	 AIsGpcDTjrbByAAVdc4xAGSBdfOYYLk9ryXEBLNu/RQvjomzKQTvXHeKzX4r9BjQe4cX/
	 wnVHF6J516viRSReMvSmh6OAis3G6Nw3cMkNXvn/+ZKVrmW61SApQ09LH4J3GsGbvXrDX
	 EpnvQTKAj2PSqUbMfW7Y69B8gcI2gp+lCDf2fdBEw4L8IWkqY0QEFls1e/XhsBWtipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dZZfHZB/";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C103860A6F44
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:11:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C103860A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dZZfHZB/
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso99764145e9.0
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206270; x=1796811070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=dZZfHZB/6XNh8i1S1g2aYSdgHqBcVEo9kwRTTh4SRPTzqAVFAeJKwgXFSCj91/9H94
         mqix9DxzyqwhNoNKtg5kn7hThCk/pcsa5Ys7s9ZuavWJYDbw8qNzinSFRXj/iWybNZLo
         oi8deFSW/54G/oFTvuiJdFma8PTGV4+vpL5cpfSwIGMtAqaC4qcOUzcelxqcDIDXas3B
         ve1ZOtpE7nx9364QZzNdLcP2rPIgRDaLfAxWqbxPKcjISSwrPeuGmI2DpJ686yVI2CJV
         E1byXu3qSQIWAOoxIDEsP2Tq3mvFA4UNHPL2VBbPBDGaFkwcVabqegtxA0Nbeggl6HC/
         bECA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206270; x=1796811070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KvNEfCJ5vmed7JblC6CzGlYveYQBbcRCKMVX1I/zrtM=;
        b=Yv+QmKZNvRnZKdVYmWMXb0GajANmmjmeH8BMqiai4wsYUehWCOavJMzbNP4dusvf7v
         nVv6TY2tg4QDcEr9QbNZYuxoN5mxhddPr8R+Ocz+unBaxrLvGNBsSqedgcuiKfRHDLfi
         VZ8RWt54DHSnnAzdU47Wy51iRZ8MU/0OlRPTmZ1CbfZXf6gm4DcjdzAqRC+LBLopYgci
         V7/KA5cqYc50ZKqf841k30RW4QaLiQh7ZyvARVrxie8NLTshTgZAyru56FkQIg+CIaZh
         uQe1Y7K5QYNU//GrjLT6EXUh2DK196GI32mnaVb60F2xgU5Whk3EZ0Md7IazneUIA3Pp
         U12w==
X-Gm-Message-State: APuU4Z9eIBqgQ7M5CdlDFmhjAHccYW0zSp1CPwoR9lXkMSy0w07F5grh
	oFNHaKFatyZ7n/l1yerPjAlKHRHLm/CincFIBqeQuFKINmqHhlfAjC5G
X-Gm-Gg: AZFdTZdcPZu5YlPXEScw+g2NEqFRwp0N5DxAqawOFwFKFJx4Y8On9ChqpGB7bWQTIiO
	O/E/VH5vtz8bIJRQ3pHKvsbmZwnt3tUpznUmwelmoE39CqcVy8ocqZU/r354sWmB8bGv1ug7PYn
	PtYBm0ZlBF0knbeNzUddFlKfpY9H1YGJhuOpCoW/aH3FNaNT39K6Sa/Ch80AEIMksDsTpalklp5
	GGmxZNxXk04hsQS1+2jsbeXuTWyNgqzSvNzfQ/hgEe8SC8N6brWjuvoeFOBTy0/MUX4h0RPjnck
	GjskNst0yJWI6J9HoCctPS2cJF6VzPZRnt/5ZtfTjwg0jGfppGGL9VM+6ZOBgmiA+6ozl1fW+0a
	d7Bl8p7wU+/0Z42ClpQPQ5Ta0dmlmkdIcG/uyoSk3RJv/bPpMjjwZS4glCQk6F6357o+ojXNLiS
	yZlf++iXE393yMbk0hg5FCBACVHP2cccZw+pf4QmSQZAe4GD28baMV+HPrS8O1buJVPcOynKNW8
	KQ6Ph22UryGw/NQa1zmHjS+3vUG75ZpbDHg8MHkvNCZbYYGlrsHXe0puqrQLYWRiujnpAIYfou+
	JXbSCJqJDphlA4MsSiBCvOPANVSeYDFrGLsm2NuQM+WNGRxDGGGeUyhaNf1oX7dEQ7c=
X-Received: by 2002:a05:600c:3b9e:b0:4a1:cf60:dcc3 with SMTP id 5b1f17b1804b1-4bb88820687mr901268145e9.29.1796206269841;
        Wed, 02 Dec 2026 02:11:09 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Date: Wed,  2 Dec 2026 11:10:36 +0100
Message-ID: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

The crypto node lists a clock (clk81 on GXL/G12A/AXG, the system clock on
A1/S4) and the binding requires it, but the driver stopped claiming and
enabling it.  Relying on the bootloader or on the clock being marked
critical is fragile, so get and enable the clock from the device tree
again.

The clock has a single entry and no clock-names, so devm_clk_get_enabled()
is called with a NULL connection id.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 8 ++++++++
 drivers/crypto/amlogic/amlogic-gxl.h      | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 18c1edad9475..02d831ae2e1b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -9,6 +9,7 @@
 
 #include <crypto/engine.h>
 #include <crypto/internal/skcipher.h>
+#include <linux/clk.h>
 #include <linux/dma-mapping.h>
 #include <linux/err.h>
 #include <linux/interrupt.h>
@@ -236,6 +237,13 @@ static int meson_crypto_probe(struct platform_device *pdev)
 	if (IS_ERR(mc->base))
 		return PTR_ERR(mc->base);
 
+	mc->busclk = devm_clk_get_enabled(&pdev->dev, NULL);
+	if (IS_ERR(mc->busclk)) {
+		err = PTR_ERR(mc->busclk);
+		dev_err(&pdev->dev, "Cannot get/enable core clock err=%d\n", err);
+		return err;
+	}
+
 	err = meson_allocate_chanlist(mc);
 	if (err)
 		return err;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 2a298763b99b..122578fd0ab0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -12,6 +12,8 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
+struct clk;
+
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
@@ -105,6 +107,7 @@ struct meson_pdata {
 /*
  * struct meson_dev - main container for all this driver information
  * @base:	base address of amlogic-crypto
+ * @busclk:	bus clock for amlogic-crypto
  * @dev:	the platform device
  * @chanlist:	array of all flow
  * @flow:	flow to use in next request
@@ -113,6 +116,7 @@ struct meson_pdata {
  */
 struct meson_dev {
 	void __iomem *base;
+	struct clk *busclk;
 	struct device *dev;
 	const struct meson_pdata *pdata;
 	struct meson_flow *chanlist;
-- 
2.47.3

