Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206057;
	b=P6LsU9hd+yIeYVVrKsifVYo9496PTrAb/9xPRsPdSj9lPzRLYoFhWpeIOnkcFv6MyP2H
	 tknayIsQ6rvQyUJ7ZhHA5QolEbZGKffDN9S++TWxdE4nufCfnDd0bsvnxaS7frFS7sRdS
	 DbFnCjkOoL87lgwEmBDFNMxelLe5XUoOMMf+YudmYs7WlSD39B1qnMjcY1yI9Dq9lpxTe
	 kopiSWw07wFw+pk7y+nwfqzSmueW9qRF5bCygq1Lq+6CzPueXqngRNcltBr4623DAH5ru
	 wEKS9vgGFIg3Pajt1/kUJa0bMIhFcuBWrhMpFvmnbLvkYUdU0pAQ8ad5/cAuX8F1Y2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
	b=wll7CJrw/N44FccCNPBEqJLLjqxiWIHKPHaaZevPhSlzk0+/ipbSEMBSiK9qT7nc9hQw
	 X83ZNRI/UzkJQXNU1bsV0D6X2MmTY5NViO0DT7k7PSs3xI60aZimrkadc6J3KdD09zb21
	 gFkFxBAvcQBf36zyi5NiR9GXFodR2Y6iBbcREKBeWWaKt+yD7c4uPLM/xfqOHOs/T8WpU
	 +XtPDNnEN6Lf5JMe5+jtFXVCdLzHAVwtGGQquvjc0IyCjmG8ZQc9Ebo427aPL7IzVoENM
	 3+lySMAS78bvv78gH95c1Wkz4X1rHHPy+HKZj4W0pCjUlq0RKJzfM6lW5u8Yh4uGjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/p47dzD";
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7913960A260A
	for <linux-crypto@vger.kernel.org>; Wed,  2 Dec 2026 10:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7913960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/p47dzD
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7623571f8f.3
        for <linux-crypto@vger.kernel.org>; Wed, 02 Dec 2026 02:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206056; x=1796810856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=P/p47dzD+rbrnzeEb0Y7qDtC+Ab1Tmac6JJOa3JDbC86wMMxxoP0YmCAX1YVHq6fmz
         KqqU2SdtvabY7D+b7Ni/eBSuT1sZEIkYPgYnV+qeK3RV4mThewI86KILRiVSjdtOHvSr
         IovJsEz+LfuX2iAsXRhpqChAQzFumJtZf4dDhDEGa1jKuoRcHOAF1qCY+g1EubaBYIGU
         3UC6/O2z8YiLgmHE4p8X7SqwC9YPExlg7Y4uXWXEiKf0Hn2R4aihOPM21MHEidAdo7FO
         /1cRl7x3eYsMsV6UMr4Gmwz1qrNlS8h/sGeEF75+1dFkaxdFvD0THFz0F0hPBlFqtzw/
         jbWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206056; x=1796810856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=pQNLHDEsivnoSuEK4EvEFNlbNh2mgZ4Q1uS8qK+10/1sNK95+axh0Mngix5HzN/8A9
         pe6JH+YiHkwXiRrLVhYLP8Vee02u8bdzhya9fRP8t5qxaLF1976UozVRY59WO9jfRowS
         87NXAs2lnDf7RCF49I3M4mpZtlpXs6TK8Qr8atp3YwK0poLDmhcZR2lwYftNvZok7lvi
         m4BuEr6xcH0hMZbZm5Tv0tg9ooUCN48qxdif6qnXNiqbnt555zU1nvdajNU8nkgknPc8
         w37aIffI+mWoJ+DteGRJ5zW0mWNS9UYRfHdQyO4HSlVAACRZ5ThWWPPoMu23+7Oy7Ypc
         g/cQ==
X-Gm-Message-State: APuU4Z8kOCcQrfFM8NbH6EiD4QpQ7B3ZvaW9qxKGcS+Dym0sAhYL0ZSc
	uDxGjLMVjQFWXsegSqvZ+kRohm4DBY3E8xqe++OQ5k5pmNENidmjUJgP
X-Gm-Gg: AZFdTZd69bk7Zt40eF7PX43lf2j+IT/1xdwG3NBjJOnBhJ7I9x1/HbyCjCKzThZqFo6
	73/osGdnmKwlsOTwmwbh35Joq54Y5b2/RBkb6VRKGDffCo6SmFQTXlE2QMpET+4IuB/OXOuE21P
	Ql3pvQCRo19H5vnMleX8NFH1kF09t36cHNbzRioR3yRJ+I8BrlufjLTFqOPOxLl4dCzIxpKn6Qy
	uVXYux4p9HCTu7faJNbwU+BXKZ+e5z1Ys8SfCjxpQ0S9nocL7n8B0xjzVPkURfiZlfixhp3GO7P
	jDQdmUkVAVBsbIGdF0OI4uvU3E0yRktr4ov8Mr+i5LF0yOHnv3A/G2xXLHLDSRX6hj/cR2F2Vk1
	bbc23KWXEiMy1G0zwUc4PvA4bMQEiibKEiFCuzJXTG3cdzmlJvim4RqfkWvXNuNnbJP4TxeHwRt
	QgM/fkENrwDYl5PI4HuwCZLVai+Lw5KvHPLdT3CjYhxIjvnib4F+ytYMZFBQ9a+e4U4l/NOoS8B
	LKrKxrzdnI3ymW4giKz/1i3kiRtuaF/n5ml2V1qXpe1tKsI0FkC3CI99m+cCmgd/N4kDXsIXZod
	Hm6ZeYA493Ob4PaRcwjLUDoamFMA67vUIKIwKHGTgPl37w==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr78270265f8f.28.1796206055812;
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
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
Subject: [PATCH v15 07/35] crypto: amlogic - Move get_engine_number()
Date: Wed,  2 Dec 2026 11:06:46 +0100
Message-ID: <20261202100714.115460-8-jnieto.alaber@gmail.com>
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

Move get_engine_number() function from cipher.c to core.c

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 9 ++-------
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 5 +++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 62aa82e1cb5d..f6c13d8fcb47 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -17,11 +17,6 @@
 #include <crypto/internal/skcipher.h>
 #include "amlogic-gxl.h"
 
-static int get_engine_number(struct meson_dev *mc)
-{
-	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
-}
-
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
 	struct scatterlist *src_sg = areq->src;
@@ -297,7 +292,7 @@ int meson_skdecrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_DECRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
@@ -315,7 +310,7 @@ int meson_skencrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_ENCRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b972df44e8b5..58d56f352dd6 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,6 +22,11 @@
 
 #include "amlogic-gxl.h"
 
+int meson_get_engine_number(struct meson_dev *mc)
+{
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
+}
+
 void meson_dma_start(struct meson_dev *mc, int flow)
 {
 	u32 offset = (mc->pdata->descs_reg + flow) << 2;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 64f2f0e63f12..e14cd5021add 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+int meson_get_engine_number(struct meson_dev *mc);
+
 void meson_dma_start(struct meson_dev *mc, int flow);
 
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
-- 
2.47.3

