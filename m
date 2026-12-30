Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644915;
	b=MChrwcgUhQHmJTqeiU1ZRBKYtuT6BqiKmBj7LxPxiC+fL1qRh5186Q6SZCVMr1CauAcX
	 uGle3NkSn7MdE2t3EWQlEqEwxZChbE3/tUAioz8KP5cOi0Mj5l+qibZ3GmcmyBldaoryn
	 a8wTZDrJgA6RgG0DNwmw6b/GQxq0WZ/g9RdLd3H1MaWnAFXA5zDCXXNU+C/yvBZ2vQtsT
	 MBlotzF4rXbxtpVTojIxaf3oR+QuijRIQAvZN6q9kLSFIA2swzLQUAXiUHTk/CV3TitOY
	 4biZ3ieSPs9kRxuboxil88AXqlgoE2FXCeilPFWTrcM34zT07eUAW2enEjTxafUEvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
	b=c1kT24N90tKuqZnOW026koj4krFJ3YChVuRQK4RaDOrknMZhl3nlR9vX6tsodv9EyTTm
	 CZx0GXQ2efEgPHc8N5qLeWGp+m7S4uifn/7SiRd/7cl/k2Qu1UyadzF2JYmv9FxQDLUjW
	 RSQTLzhRYddqBauRO61FKIgVSk2qc/Pvm1WCoeVJcwDrV9XnZyn7T4FnuPFXzRDjfVsCO
	 8si4bl2tWY5TRLzUOGFUs/kHrloL7q+Nbco+xlPaUFBZ1YGBTTqG3BDr9gOmrgyNVCEVw
	 g8w4//iaDI9YXzQsmkz3daxGTMSoDjuab9r/3j1utzBJExrlqvHEygC2t/uxlXh5S7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g/t3dMr5";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BDF606A68E
	for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 15:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BDF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g/t3dMr5
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7656669f6so42784525ad.3
        for <linux-crypto@vger.kernel.org>; Wed, 30 Dec 2026 07:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644915; x=1799249715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=g/t3dMr5wAb58wbsJznLAN1IYqKCgeL7ZP+D2+61lrHDAkpS3fu8uSK7k7+VtKouDI
         Jal1SjhDe7e1Lm/FLu4kNEE2kYm8TgOnV2Yf0Nk8F/oKBExR5nPaxPwcIvSTqHcxC65P
         8fYtvqpID2SiRegjrl9X5KU9VVDqhLhsqWo9zJ3ocnt+PNo5migJLZZXJLV+ZCtrwnwM
         sNQ/HJw4jlLymJnj/qr8Q66e16PJb9TWgYI4hwE4KuXvk7TbtJCv84Tr64I3w65QjVPN
         miZ1dRVd+8GtYqSk+j+wCPoV3zhbN4pgPK9HdWr0ri9vAAqqwjPvcvkKiIKYr1FyjjIY
         i4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644915; x=1799249715;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdUPPtXqpo8w+2UkwvkMHddp6gi8iO7GOu/WsPBCo1Y=;
        b=asydyr8fisJHCFZSAfK4jEGJI0XpAMx3VcMkFd5UXv5nwwKz2i2jay52dXRDs9h30J
         3zx9Qh00ZEHrF1V7yC+1bCNhem3N4S2Zv10xIjbOJEeRaXLPdIiOt2s1jQsjcl2yUDiT
         75L8OFRc0ZVw2smPGlat0RdnbHYZ+tFgXeSszSMoE8M4FYPsKwnckPeuyPlJ1v8ACTVi
         THnWuMOJ5XMK1WAfBJpwPpB5I+JDE6H+sBEhul2lP1j5ZKhF4YR0MMiJIQwFywd0Gxrt
         dXONzeEX1bfQVOl56knftHGCZWWVEnMU7aFCj/itcYXaW4g9wiSmDWyOnp7alhF8ZjUq
         2q4w==
X-Forwarded-Encrypted: i=1; AL+hErGLMQ+g2wIpzuzmd5mV/zYNZB3/LyHjDdKBF6AgevVCzp6V6zWrgelYEQTEDfMGdtysyTiOujj5CreZAW8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqZY/k09fhZMSCBAzTOQoGojXQXyByrRiyVDdfTn/cME9aLF/g
	dH7TBlLtActNxpeps8qtEihoeoYNo5FvF9khoCHtaBZ4wnmk7FHvE8Gu
X-Gm-Gg: AZFdTZdY7EIqGDH/2AziEf2mk8LJCYQgpMsXPAq//Vu68hQFgnibFUggpBjdpjK7PTR
	2H/uknkWJvSOqVtL7c/l33flOq2P6qs8/Jt6305uh9C6ACDBm4On7vyZP4H9acl4yK66iG6E0Oi
	m6d8YxtCR19yy5x8T/RPkDaTW0bSB9esGCGkH2/oAjZJDq0KBhmaohBCHmacB12OGbemkgx1GzN
	aQisfv+ZNgRprQaMeiCfcuObxnBnTx8Ht4oDEbpjC3/tiiKeY5fBH+cALoWl19FPoyi/3ejxLvf
	dNYgimaRSDmClMCleZ8Q3pu6vJ/7Ou4wf4vhYy7Q7NwdrDfdzB7vNPeCvXOUyyw177K5DZkiHqi
	s9BT9qKnIvLYo6mTzJQ9Pq2Oix017AIvwRIK/rk3fznLeo7HoQKSULfBcxCs+fZRDjlbaKB5S7O
	sdW1DblRvDklw0a7m+HuQlsmkiruSnTkryD/SHJ4zKrhon8eJuOhxvG65Ug7eg9ufrA0VF4Hy9j
	oIJL5fu/UE5EWrcGlamMbykRhGm4CpNO8UagNnhD4t4Zy968SdaWMumcKX97IAxXZhq6XSpzBjU
	qA/SxGX8rlAW6z8ikOboyY+0VNq24au07u8=
X-Received: by 2002:a17:902:d2c2:b0:2ef:e285:7086 with SMTP id d9443c01a7336-2f77237bf35mr193526395ad.13.1798644914493;
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm210349235ad.12.2026.12.30.07.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:35:14 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: aspeed - free IRQ before tasklet_kill() in aspeed_hace_remove()
Date: Wed, 30 Dec 2026 23:35:07 +0800
Message-ID: <20261230153507.1757728-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

aspeed_hace_probe() registers aspeed_hace_irq() via devm_request_irq()
before enabling the clock, initializing the hash and crypto tasklets,
and allocating the four DMA buffers. In aspeed_hace_remove(),
crypto_engine_exit(), tasklet_kill(), and clk_disable_unprepare() run
without freeing hace_dev->irq.

As a result, aspeed_hace_irq() remains active across tasklet_kill(),
clock disable, and devres DMA teardown. An interrupt arriving during
removal or probe error can touch unclocked registers and re-schedule
either done_task after tasklet_kill(), causing a use-after-free once
devres frees the DMA buffers and hace_dev.

Move devm_request_irq() to right before aspeed_hace_register(), kill
both tasklets on late DMA allocation or IRQ request failure, and call
devm_free_irq() and tasklet_kill() before crypto_engine_exit() in
aspeed_hace_remove().

Fixes: 108713a713c7 ("crypto: aspeed - Add HACE hash driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_ASPEED=y, CONFIG_CRYPTO_DEV_ASPEED_HACE_HASH=y,
  CONFIG_CRYPTO_DEV_ASPEED_HACE_CRYPTO=y, make W=1, 0 warnings).
  Reproduced pre-fix KASAN slab-use-after-free in
  aspeed_hace_hash_done_task and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/crypto/aspeed/aspeed-hace.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/crypto/aspeed/aspeed-hace.c b/drivers/crypto/aspeed/aspeed-hace.c
index 4c44304..dd5776e 100644
--- a/drivers/crypto/aspeed/aspeed-hace.c
+++ b/drivers/crypto/aspeed/aspeed-hace.c
@@ -128,11 +128,6 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (hace_dev->irq < 0)
 		return hace_dev->irq;
 
-	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
-			      dev_name(&pdev->dev), hace_dev);
-	if (rc)
-		return rc;
-
 	/* Get clk and enable it */
 	hace_dev->clk = devm_clk_get(&pdev->dev, NULL);
 	if (IS_ERR(hace_dev->clk)) {
@@ -185,7 +180,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!hash_engine->ahash_src_addr) {
 		dev_err(&pdev->dev, "Failed to allocate dma buffer\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine context used */
@@ -197,7 +192,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_ctx) {
 		dev_err(&pdev->dev, "Failed to allocate cipher ctx dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine input used */
@@ -209,7 +204,7 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 	if (!crypto_engine->cipher_addr) {
 		dev_err(&pdev->dev, "Failed to allocate cipher addr dma\n");
 		rc = -ENOMEM;
-		goto err_engine_crypto_start;
+		goto err_tasklet_kill;
 	}
 
 	/* Allocate DMA buffer for crypto engine output used */
@@ -222,16 +217,24 @@ static int aspeed_hace_probe(struct platform_device *pdev)
 		if (!crypto_engine->dst_sg_addr) {
 			dev_err(&pdev->dev, "Failed to allocate dst_sg dma\n");
 			rc = -ENOMEM;
-			goto err_engine_crypto_start;
+			goto err_tasklet_kill;
 		}
 	}
 
+	rc = devm_request_irq(&pdev->dev, hace_dev->irq, aspeed_hace_irq, 0,
+			      dev_name(&pdev->dev), hace_dev);
+	if (rc)
+		goto err_tasklet_kill;
+
 	aspeed_hace_register(hace_dev);
 
 	dev_info(&pdev->dev, "Aspeed Crypto Accelerator successfully registered\n");
 
 	return 0;
 
+err_tasklet_kill:
+	tasklet_kill(&crypto_engine->done_task);
+	tasklet_kill(&hash_engine->done_task);
 err_engine_crypto_start:
 	crypto_engine_exit(hace_dev->crypt_engine_crypto);
 err_engine_hash_start:
@@ -249,13 +252,14 @@ static void aspeed_hace_remove(struct platform_device *pdev)
 	struct aspeed_engine_hash *hash_engine = &hace_dev->hash_engine;
 
 	aspeed_hace_unregister(hace_dev);
-
-	crypto_engine_exit(hace_dev->crypt_engine_hash);
-	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+	devm_free_irq(&pdev->dev, hace_dev->irq, hace_dev);
 
 	tasklet_kill(&hash_engine->done_task);
 	tasklet_kill(&crypto_engine->done_task);
 
+	crypto_engine_exit(hace_dev->crypt_engine_hash);
+	crypto_engine_exit(hace_dev->crypt_engine_crypto);
+
 	clk_disable_unprepare(hace_dev->clk);
 }
 
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

